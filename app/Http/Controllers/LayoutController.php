<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Episode;
use App\Models\Genre;
use App\Models\LinkMovie;
use App\Models\Move_Genre;
use App\Models\Movie;
use App\Models\Movie_Category;
use App\Models\Rating;
use App\Models\Info;
use Exception;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Http\Request;
use Http;

class LayoutController extends Controller
{
    public function home()
    {
        $getInfoMeta = Info::first();
        $metaTitle = $getInfoMeta->info_title;
        $metaDescription = $getInfoMeta->info_description;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        $getMovieCategory = Category::with('movie')
            ->where('category_status', 1)
            ->orderBy('category_position', 'ASC')
            ->take(10)
            ->get()->map(function ($query) {
                $query->setRelation('movie', $query->movie->take(16));
                return $query;
            });
        $getMovieHot = Movie::withCount('episode')
            ->where('movie_hot', 1)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->get();
        return view('layouts.page.home', [
            'getMovie' => $getMovieCategory,
            'getMovieHot' => $getMovieHot,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function category($slug)
    {
        $getCategory = Category::where('category_slug', $slug)->first();
        $metaTitle = $getCategory->category_title;
        $metaDescription = $getCategory->category_description;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        $getMovieCategory = Movie_Category::where('category_id', $getCategory->category_id)->get();
        $listCategory = [];
        foreach ($getMovieCategory as $movieCategory) {
            $listCategory[] = $movieCategory->category_id;
        }
        $getMovie = Movie::withCount('episode')
            ->whereIn('category_id', $listCategory)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.category', [
            'getCategory' => $getCategory,
            'getMovie' => $getMovie,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function movie($slug)
    {
        $getMovie = Movie::with('category', 'genre', 'movie_genre', 'country', 'movie_category')
            ->where('movie_slug', $slug)
            ->where('movie_status', 1)
            ->first();
        $metaTitle = $getMovie->movie_title;
        $metaDescription = $getMovie->movie_description;
        $metaImage = $getMovie->movie_image;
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
        $getRating = Rating::where('movie_id', $getMovie->movie_id)->avg('rating_value');
        $getRating = round($getRating);
        $countTotal = Rating::where('movie_id', $getMovie->movie_id)->count();
        $countView = $getMovie->movie_count_views;
        $countView = $countView + 1;
        $getMovie->movie_count_views = $countView;
        $getMovie->save();

        return view('layouts.page.movie', [
            'getMovie' => $getMovie,
            'getEpisode' => $getEpisode,
            'listMovieRelate' => $listMovieRelate,
            'getFirstEpisode' => $getFirstEpisode,
            'countEpisode' => $countEpisode,
            'rating' => $getRating,
            'countTotal' => $countTotal,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function country($slug)
    {
        $getCountry = Country::where('country_slug', $slug)->first();
        $metaTitle = $getCountry->country_title;
        $metaDescription = $getCountry->country_description;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        $getMovie = Movie::withCount('episode')
            ->where('country_id', $getCountry['country_id'])
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.country', [
            'getCountry' => $getCountry,
            'getMovie' => $getMovie,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function genre($slug)
    {
        $getGenre = Genre::where('genre_slug', $slug)->first();
        $metaTitle = $getGenre->genre_title;
        $metaDescription = $getGenre->genre_description;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        $getGenreMovie = Move_Genre::where('genre_id', $getGenre->genre_id)->get();
        $listGenre = [];
        foreach ($getGenreMovie as $movie) {
            $listGenre[] = $movie->movie_id;
        }
        $getMovie = Movie::withCount('episode')
            ->whereIn('movie_id', $listGenre)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        return view('layouts.page.genre', [
            'getGenre' => $getGenre,
            'getMovie' => $getMovie,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function episode()
    {
        return view('layouts.page.episode');
    }

    public function watch($slug, $ep = null, $active = null)
    {
        try {
        
            $getMovie = Movie::with('category', 'genre', 'movie_genre', 'movie_category', 'country', 'episode')
                ->where('movie_slug', $slug)
                ->where('movie_status', 1)
                ->first();
    
            if (!$getMovie) {
                return view('layouts.page.watch')->with('error', 'Không tìm thấy phim! Lỗi vui chọn phim khác');
            }
            
            $metaTitle = 'Xem phim: ' . $getMovie->movie_title;
            $metaDescription = $getMovie->movie_description;
            $metaImage = $getMovie->movie_image;

            $episode = 1;
            if ($ep) {
                $episode = substr($ep, 4); // giả sử $ep = "tap-1"
            }

            $getEpisode = Episode::where('movie_id', $getMovie->movie_id)
                ->where('episode', $episode)
                ->first();

            if (!$getEpisode) {
                return view('layouts.page.watch')->with('error', 'Không tìm thấy tập phim này!');
            }

            $getlistEpisode = Episode::where('movie_id', $getMovie->movie_id)
                ->orderBy('episode_id', 'ASC')
                ->get()
                ->unique('server');

            $getlisteachEpisode = Episode::where('movie_id', $getMovie->movie_id)
                ->orderBy('episode_id', 'ASC')
                ->get();

            $listMovieRelate = Movie::query()
                ->join('genre', 'movie.genre_id', 'genre.genre_id')
                ->join('category', 'movie.category_id', 'category.category_id')
                ->join('country', 'movie.country_id', 'country.country_id')
                ->where('movie.category_id', $getMovie['category_id'])
                ->whereNotIn('movie.movie_slug', [$slug])
                ->where('movie.movie_status', 1)
                ->get();

            $getlinkServer = LinkMovie::orderBy('linkmovie_id', 'DESC')->get();

            return view('layouts.page.watch', [
                'getMovie' => $getMovie,
                'getEpisode' => $getEpisode,
                'getlistEpisode' => $getlistEpisode,
                'getlisteachEpisode' => $getlisteachEpisode,
                'ep' => $episode,
                'listMovieRelate' => $listMovieRelate,
                'metaTitle' => $metaTitle,
                'metaDescription' => $metaDescription,
                'metaImage' => $metaImage,
                'getlinkServer' => $getlinkServer,
                'activeServer' => $active,
            ]);
        } catch (Exception $e) {
            return view('layouts.page.watch')->with('error', 'Đã xảy ra lỗi, vui lòng thử lại sau!');
        }
    }


    public function yearMovie($year)
    {
        $metaTitle = 'Năm phim ' . $year;
        $metaDescription = 'Tìm phim năm ' . $year;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        $getMovie = Movie::withCount('episode')
            ->where('movie_year', $year)
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(5);
        return view('layouts.page.year', [
            'getMovie' => $getMovie,
            'yearMovie' => $year,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }

    public function tagsMovie($tags)
    {
        $getMovie = Movie::withCountr('episode')
            ->where('movie_tags', 'LIKE', '%' . $tags . '%')
            ->where('movie_status', 1)
            ->orderBy('created_at', 'DESC')
            ->paginate(40);
        $metaTitle = $tags;
        $metaDescription = $tags;
        $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
        return view('layouts.page.tags', [
            'getMovie' => $getMovie,
            'tagsMovie' => $tags,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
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
                ->take(5)
                ->get();
        } else {
            $getMovie = Movie::where('movie_topview', $data['position'])
                ->where('movie_status', 1)
                ->orderBy('created_at', 'DESC')
                ->take(5)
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
            $getViewMovie = $movie->movie_count_views;
            if ($getViewMovie == 0) {
                $getViewMovie = rand(10, 99999);
            }
            ;
            $htmlOuput .= '
                <div class="item">
                <a href="' . route("movie", $movie->movie_slug) . '" title="' . $movie->movie_title . '">
                    <div class="item-link">
                        <img src="' . asset($movie->movie_image) . '" class="lazy post-thumb" alt="' . $movie->movie_title . '" title="' . $movie->movie_title . '" />
                        <span class="is_trailer">' . $resolution . '</span>
                    </div>
                    <p class="title">' . $movie->movie_title . '</p>
                </a>
                <div class="viewsCount" style="color: #9d9d9d;">' . number_format($getViewMovie) . ' lượt xem</div>
                <div class="viewsCount" style="color: #9d9d9d;">Năm:' . $movie->movie_year . '</div>
                        <div style="float: left;">
                                <ul class="list-inline rating" title="Average Rating">';

            for ($count = 1; $count <= 5; $count++) {

                $htmlOuput .= '<li title="star_rating"
                                            class="rating"
                                            style="cursor:pointer; font-size:20px; color:#ffcc00; padding:0">&#9733;</li>';
            }

            $htmlOuput .= '</ul>
                        </div>
            </div>
            ';
        }
        echo $htmlOuput;
    }

    public function searchMovie()
    {
        if (isset($_GET['keyMovie'])) {
            $getMovie = Movie::withCount('episode')
                ->where('movie_title', 'LIKE', '%' . $_GET['keyMovie'] . '%')
                ->where('movie_status', 1)
                ->orderBy('created_at', 'DESC')
                ->paginate(40);
            $metaTitle = 'Tìm kiếm phim: ' . $_GET['keyMovie'];
            $metaDescription = 'Phim hay ' . $_GET['keyMovie'];
            $metaImage = 'uploads/movie/64eb19ebbae51-logo.webp';
            return view('layouts.page.search', [
                'getMovie' => $getMovie,
                'keySearch' => $_GET['keyMovie'],
                'metaTitle' => $metaTitle,
                'metaDescription' => $metaDescription,
                'metaImage' => $metaImage,
            ]);
        } else {
            return redirect()->to('/');
        }
    }

    public function findMovie(Request $request)
    {
        $data = $request->all();
        $metaTitle = 'Lọc phim';
        $metaDescription = 'lọc phim theo thể loại';
        $metaImage = '';
        $movie = Movie::withCount('episode');
        if ($data['order'] == '' && $data['genre'] == '' && $data['country'] == '' && $data['year'] == '') {
            return redirect()->back();
        }
        if ($data['genre'])
            $movie = $movie->where('genre_id', $data['genre']);
        if ($data['country'])
            $movie = $movie->where('country_id', $data['country']);
        if ($data['year'])
            $movie = $movie->where('movie_year', $data['year']);
        if ($data['order'])
            $movie = $movie->orderBy($data['order'], 'DESC');
        $movie = $movie->with('movie_genre');
        $listMovie = array();
        foreach ($movie as $mov) {
            foreach ($mov->movie_genre as $movie_gen) {
                $listMovie = $movie->whereIn('genre_id', [$movie_gen->genre_id]);
            }
        }
        $listMovie = $movie->paginate(40);

        return view('layouts.page.filter', [
            'getMovie' => $listMovie,
            'metaTitle' => $metaTitle,
            'metaDescription' => $metaDescription,
            'metaImage' => $metaImage,
        ]);
    }
}

