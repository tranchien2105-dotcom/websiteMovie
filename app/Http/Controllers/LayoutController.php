<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Genre;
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
        $getMovie = Movie::query()
            ->join('genre', 'movie.genre_id', 'genre.genre_id')
            ->join('category', 'movie.category_id', 'category.category_id')
            ->join('country', 'movie.country_id', 'country.country_id')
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
        return view('layouts.page.movie', [
            'getMovie' => $getMovie,
            'listMovieRelate' => $listMovieRelate,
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
        $getMovie = Movie::where('genre_id', $getGenre['genre_id'])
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
    }

    public function watch()
    {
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
}
