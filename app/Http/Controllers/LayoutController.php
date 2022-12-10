<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Episode;
use App\Models\Genre;
use App\Models\Move_Genre;
use App\Models\Movie;
use Illuminate\Http\Request;

class LayoutController extends Controller
{
    public function home()
    {
        $getMovieCategory = Category::with('movie')
            ->where('category_status', 1)
            ->orderBy('category_id')
            ->take(10)
            ->get();
        $getMovieHot = Movie::where('movie_hot', 1)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->get();
        return view('layouts.page.home', [
            'getMovie'    => $getMovieCategory,
            'getMovieHot' => $getMovieHot
        ]);
    }

    public function category($slug)
    {
        $getCategory = Category::where('category_slug', $slug)->first();
        $getMovie = Movie::where('category_id', $getCategory['category_id'])
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.category', [
            'getCategory' => $getCategory,
            'getMovie'    => $getMovie,
        ]);
    }

    public function movie($slug)
    {
        $getMovie = Movie::with('category', 'genre', 'movie_genre', 'country')
            ->where('movie_slug', $slug)
            ->where('movie_status', 1)
            ->first();
        $listMovieRelate = Movie::query()
            ->join('genre', 'movie.genre_id', 'genre.genre_id')
            ->join('category', 'movie.category_id', 'category.category_id')
            ->join('country', 'movie.country_id', 'country.country_id')
            ->where('movie.category_id', $getMovie['category_id'])
            ->whereNotIn('movie.movie_slug', [$slug])
            ->where('movie.movie_status', 1)
            ->get();
        $getEpisode = Episode::with('movie')
            ->where('movie_id', $getMovie->movie_id)
            ->orderBy('created_at', 'DESC')
            ->take(3)
            ->get();
        $getFirstEpisode = Episode::with('movie')
            ->where('movie_id', $getMovie->movie_id)
            ->orderBy('created_at', 'DESC')
            ->take(1)
            ->first();
        $countEpisode = Episode::with('movie')
            ->where('movie_id', $getMovie->movie_id)
            ->count();
        return view('layouts.page.movie', [
            'getMovie' => $getMovie,
            'getEpisode' => $getEpisode,
            'listMovieRelate' => $listMovieRelate,
            'getFirstEpisode' => $getFirstEpisode,
            'countEpisode' => $countEpisode,
        ]);
    }

    public function country($slug)
    {
        $getCountry = Country::where('country_slug', $slug)->first();
        $getMovie = Movie::where('country_id', $getCountry['country_id'])
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.country', [
            'getCountry' => $getCountry,
            'getMovie'   => $getMovie,
        ]);
    }

    public function genre($slug)
    {
        $getGenre = Genre::where('genre_slug', $slug)->first();
        $getGenreMovie = Move_Genre::where('genre_id', $getGenre->genre_id)->get();
        $listGenre = [];
        foreach ($getGenreMovie as $movie) {
            $listGenre[] = $movie->movie_id;
        }
        $getMovie = Movie::whereIn('movie_id', $listGenre)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.genre', [
            'getGenre' => $getGenre,
            'getMovie' => $getMovie,
        ]);
    }

    public function episode()
    {
        return view('layouts.page.episode');
    }

    public function watch($slug, $ep)
    {
        $getMovie = Movie::with('category', 'genre', 'movie_genre', 'country', 'episode')
            ->where('movie_slug', $slug)
            ->where('movie_status', 1)
            ->first();
        if (isset($ep)) {
            $episode = $ep;
            $episode = substr($ep, 4, 1);
        } else {
            $episode = 1;
        }
        $getEpisode = Episode::where('movie_id', $getMovie->movie_id)
            ->where('episode', $episode)
            ->first();
        return view('layouts.page.watch', [
            'getMovie' => $getMovie,
            'getEpisode' => $getEpisode,
            'ep' => $episode,
        ]);
    }

    public function yearMovie($year)
    {
        $getMovie = Movie::query()
            ->where('movie_year', $year)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);

        return view('layouts.page.year', [
            'getMovie'  => $getMovie,
            'yearMovie' => $year,
        ]);
    }

    public function tagsMovie($tags)
    {
        $getMovie = Movie::query()
            ->where('movie_tags', 'LIKE', '%' . $tags . '%')
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.tags', [
            'getMovie'  => $getMovie,
            'tagsMovie' => $tags,
        ]);
    }

    public function filterMovie(Request $request)
    {
        $data = $request->all();
        if (!$data) {
            // Deafult movie top view to day
            $getMovie = Movie::where('movie_topview', 0)
                ->where('movie_status', 1)
                ->orderBy('created_at', 'DESC')
                ->take(20)
                ->get();
        } else {
            $getMovie = Movie::where('movie_topview', $data['position'])
                ->where('movie_status', 1)
                ->orderBy('created_at', 'DESC')
                ->take(20)
                ->get();
        }
        $htmlOuput = '';
        foreach ($getMovie as $movie) {
            if ($movie->movie_resolution == 0) {
                $resolution = 'HD';
            } else if ($movie->movie_resolution == 1) {
                $resolution = 'SD';
            } else if ($movie->movie_resolution == 2) {
                $resolution = 'HDCam';
            } else if ($movie->movie_resolution == 3) {
                $resolution = 'Cam';
            } else if (($movie->movie_resolution == 4)) {
                $resolution = 'FullHD';
            } else if (($movie->movie_resolution == 5)) {
                $resolution = 'Trailer';
            }
            $htmlOuput .= '
                <div class="item">
                <a href="' . route("movie", $movie->movie_slug) . '" title="' . $movie->movie_title . '">
                    <div class="item-link">
                        <img src="' . asset($movie->movie_image) . '" class="lazy post-thumb" alt="' . $movie->movie_title . '" title="' . $movie->movie_title . '" />
                        <span class="is_trailer">' . $resolution . '</span>
                    </div>
                    <p class="title">' . $movie->movie_title . '</p>
                </a>
                <div class="viewsCount" style="color: #9d9d9d;">3.2K lượt xem</div>
                <div style="float: left;">
                    <span class="user-rate-image post-large-rate stars-large-vang" style="display: block;/* width: 100%; */">
                        <span style="width: 0%"></span>
                    </span>
                </div>
            </div>
            ';
        }
        echo $htmlOuput;
    }

    public function searchMovie()
    {
        if (isset($_GET['keyMovie'])) {
            $getMovie = Movie::where('movie_title', 'LIKE', '%' . $_GET['keyMovie'] . '%')
                ->where('movie_status', 1)
                ->orderBy('created_at', 'DESC')
                ->paginate(40);
            return view('layouts.page.search', [
                'getMovie'   => $getMovie,
                'keySearch'  => $_GET['keyMovie'],
            ]);
        } else {
            return redirect()->to('/');
        }
    }
}
