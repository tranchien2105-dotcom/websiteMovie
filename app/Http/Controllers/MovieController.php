<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Episode;
use App\Models\Genre;
use App\Models\Move_Genre;
use App\Models\Movie;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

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
        $listMovie = Movie::with('category', 'movie_genre', 'country', 'genre')
            ->orderBy('created_at', 'DESC')
            ->get();
        $destinationPath = public_path() . "/json/";
        if (!is_dir($destinationPath)) {
            mkdir($destinationPath, 0777, true);
        }
        File::put($destinationPath . 'movie.json', json_encode($listMovie));
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre   = Genre::all();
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
            'sotap'            => $data['sotap'],
            'movie_resolution' => $data['resolution'],
            'movie_time'       => $data['time'],
            'movie_about'      => $data['about'],
            'movie_trailer'    => $data['trailer'],
            'movie_subtitle'   => $data['subtitle'],
            'movie_image'      => createImage($request->file('image')),
            'movie_hot'        => $data['hot'],
            'genre_id'         => $data['genre'][0],
            'country_id'       => $data['country'],
            'category_id'      => $data['category']
        ];
        $getIdMovie = Movie::insertGetId($movie);
        foreach ($data['genre'] as $value) {
            Move_Genre::insert([
                'genre_id' => $value,
                'movie_id' => $getIdMovie
            ]);
        }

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
        $listMovie = Movie::with('category', 'movie_genre', 'country')
            ->orderBy('created_at', 'DESC')
            ->get();
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre   = Genre::all();
        $lisCategory = Category::pluck('category_title', 'category_id');
        $getMovie    = Movie::where('movie_id', $id)->first();
        $getGenreMovie = $getMovie->movie_genre;
        return view('admin.movie.create', [
            'listMovie'    => $listMovie,
            'listCountry'  => $listCountry,
            'listGenre'    => $listGenre,
            'listCategory' => $lisCategory,
            'getGenreMovie'  => $getGenreMovie,
            'movie'          => $getMovie,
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

        $movie = Movie::where('movie_id', $id)->first();
        $movie->movie_title = $data['title'];
        $movie->movie_description = $data['description'];
        $movie->movie_resolution = $data['resolution'];
        $movie->movie_subtitle = $data['subtitle'];
        $movie->movie_status = $data['status'];
        $movie->sotap = $data['sotap'];
        $movie->movie_about = $data['about'];
        $movie->movie_time = $data['time'];
        $movie->movie_trailer = $data['trailer'];
        $movie->movie_tags = $data['tags'];
        $movie->movie_hot = $data['hot'];
        $movie->movie_slug = $data['slug'];
        $movie->movie_image = $getFileImage;
        $movie->country_id = $data['country'];
        $movie->category_id = $data['category'];
        $movie->created_at = Carbon::now('Asia/Ho_Chi_Minh');
        $movie->updated_at = Carbon::now('Asia/Ho_Chi_Minh');
        foreach ($data['genre'] as $value) {
            $movie->genre_id = $value[0];
        }
        $movie->save();
        $movie->movie_genre()->sync($data['genre']);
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
        Move_Genre::whereIn('movie_id', [$getMovie->movie_id])->delete();
        Episode::whereIn('movie_id', [$getMovie->movie_id])->delete();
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

    public function updateSeasonMovie(Request $request)
    {
        $data = $request->all();
        Movie::where('movie_id', $data['idMovie'])->update([
            'movie_season' => $data['season'],
        ]);
    }
}
