<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Genre;
use App\Models\Movie;
use Illuminate\Http\Request;

class MovieController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listMovie = Movie::select('*', 'genre.genre_title', 'category.category_title', 'country.country_title')
            ->join('genre', 'movie.genre_id', 'genre.genre_id')
            ->join('category', 'movie.category_id', 'category.category_id')
            ->join('country', 'movie.country_id', 'country.country_id')
            ->get();
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre = Genre::pluck('genre_title', 'genre_id');
        $lisCategory = Category::pluck('category_title', 'category_id');
        return view('admin.movie.create', [
            'listMovie'    => $listMovie,
            'listCountry'  => $listCountry,
            'listGenre'    => $listGenre,
            'listCategory' => $lisCategory,
        ]);
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $data = $request->all();
        $movie = [
            'movie_title' => $data['title'],
            'movie_en'    => $data['title_en'],
            'movie_description' => $data['description'],
            'movie_status'     => $data['status'],
            'movie_tags'       => $data['tags'],
            'movie_slug'       => $data['slug'],
            'movie_resolution' => $data['resolution'],
            'movie_time'       => $data['time'],
            'movie_subtitle'   => $data['subtitle'],
            'movie_image'      => createImage($request->file('image')),
            'movie_hot'        => $data['hot'],
            'genre_id'         => $data['genre'],
            'country_id'       => $data['country'],
            'category_id'      => $data['category']
        ];
        Movie::insert($movie);
        return redirect()->back();
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $listMovie = Movie::select('*', 'genre.genre_title', 'category.category_title', 'country.country_title')
            ->join('genre', 'movie.genre_id', 'genre.genre_id')
            ->join('category', 'movie.category_id', 'category.category_id')
            ->join('country', 'movie.country_id', 'country.country_id')
            ->get();
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre   = Genre::pluck('genre_title', 'genre_id');
        $lisCategory = Category::pluck('category_title', 'category_id');
        $getMovie    = Movie::where('movie_id', $id)->first();
        return view('admin.movie.create', [
            'listMovie'    => $listMovie,
            'listCountry'  => $listCountry,
            'listGenre'    => $listGenre,
            'listCategory' => $lisCategory,
            'movie'        => $getMovie,
        ]);
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $data = $request->all();
        $getMovie = Movie::where('movie_id', $id)->first();
        $getImageMovie = $getMovie['movie_image'];
        $getFileImage = $request->file('image');
        if (!$getFileImage) {
            $getFileImage = $getMovie['movie_image'];
        } else {
            if ($getImageMovie) {
                unlink("$getImageMovie");
            }
            $getFileImage = createImage($request->file('image'));
        }
        $movie = [
            'movie_title' => $data['title'],
            'movie_en'    => $data['title_en'],
            'movie_description' => $data['description'],
            'movie_resolution'  => $data['resolution'],
            'movie_subtitle' => $data['subtitle'],
            'movie_status'   => $data['status'],
            'movie_time'     => $data['time'],
            'movie_tags'     => $data['tags'],
            'movie_hot'      => $data['hot'],
            'movie_slug'     => $data['slug'],
            'movie_image'    => $getFileImage,
            'genre_id'       => $data['genre'],
            'country_id'     => $data['country'],
            'category_id'    => $data['category']
        ];
        Movie::where('movie_id', $id)->update($movie);
        return redirect()->back();
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $getMovie = Movie::where('movie_id', $id)->first();
        $getImageMovie = $getMovie['movie_image'];
        if ($getImageMovie) {
            unlink("$getImageMovie");
        }
        Movie::where('movie_id', $id)->delete();
        return redirect()->back();
    }

    public function updateYearMovie(Request $request)
    {
        $data = $request->all();
        Movie::where('movie_id', $data['idMovie'])->update([
            'movie_year' => $data['year'],
        ]);
    }
}
