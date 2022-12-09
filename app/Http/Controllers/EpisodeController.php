<?php

namespace App\Http\Controllers;

use App\Models\Episode;
use App\Models\Movie;
use Illuminate\Http\Request;

class EpisodeController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listMovie = Movie::orderBy('created_at', 'DESC')
            ->pluck('movie_title', 'movie_id');
        return view('admin.episode.create', [
            'listMovie' => $listMovie,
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
        $episode = [
            'episode_link' => $data['link'],
            'movie_id'     => $data['movie_id'],
            'episode'      => $data['episode'],
        ];
        Episode::insert($episode);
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
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
    }

    public function selectEpisode()
    {
        $id = $_GET['id'];
        $getMovie = Movie::where('movie_id', $id)->first();
        $htmlOutput = ' <option value=""> --- Chọn tập phim --- </option>';
        for ($i = 1; $i <= $getMovie->sotap; $i++) {
            $htmlOutput .= '<option value="' . $i . '"> ' . $i . ' </option>';
        }
        echo $htmlOutput;
    }
}
