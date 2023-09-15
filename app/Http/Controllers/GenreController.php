<?php

namespace App\Http\Controllers;

use App\Models\Genre;
use Illuminate\Http\Request;

class GenreController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $listGenre = Genre::all();
        return view('admin.genre.list', [
            'listGenre' => $listGenre,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listGenre = Genre::all();
        return view('admin.genre.create', [
            'listGenre' => $listGenre,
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
        $validation = $request->validate([
            'title' => 'required|max:255',
            'description' => 'required',
            'status' => 'required',
            'slug' => 'required'
        ],[
            'title.required' => 'Chưa nhập tên thể loại',
            'description.required' => 'Chưa nhập miêu tả',
            'status.required' => 'Chưa nhập trạng thái',
            'slug.required' => 'Chưa nhập slug',
        ]);
        $genre = [
            'genre_title' => $data['title'],
            'genre_description' => $data['description'],
            'genre_status'   => $data['status'],
            'genre_slug'   => $data['slug']
        ];
        Genre::insert($genre);
        return redirect()->route('genre.index');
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
        $listGenre = Genre::all();
        $genre = Genre::where('genre_id', $id)->first();
        return view('admin.genre.create', [
            'listGenre' => $listGenre,
            'genre' => $genre,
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
        $genre = [
            'genre_title' => $data['title'],
            'genre_description' => $data['description'],
            'genre_status'   => $data['status'],
            'genre_slug'   => $data['slug'],
        ];
        Genre::where('genre_id', $id)->update($genre);
        return redirect()->route('genre.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        Genre::where('genre_id', $id)->delete();
        return redirect()->back();
    }
}
