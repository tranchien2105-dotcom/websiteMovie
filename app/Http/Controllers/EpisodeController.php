<?php

namespace App\Http\Controllers;

use App\Models\Episode;
use App\Models\LinkMovie;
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
        $listEpisode = Episode::with('movie')->orderBy('episode', 'ASC')->get();
        return view('admin.episode.index', [
            'listEpisode' => $listEpisode,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $getLinkMovie = LinkMovie::orderBy('linkmovie_id', 'DESC')->pluck('linkmovie_title', 'linkmovie_id');
        $listMovie = Movie::orderBy('created_at', 'DESC')
            ->pluck('movie_title', 'movie_id');
        return view('admin.episode.create', [
            'listMovie' => $listMovie,
            'getLinkMovie' => $getLinkMovie,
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
        $checkEpisode = Episode::where('episode', $data['episode'])
            ->where('movie_id', $data['movie_id'])
            ->where('server', $data['linkserver'])
            ->count();
        if ($checkEpisode > 0) {
            toastr()->warning('Đã có tập phim', 'Không thành công', ['timeOut' => 5000]);
            return redirect()->back();
        }
        $episode = [
            'episode_link' => $data['link'],
            'movie_id' => $data['movie_id'],
            'episode' => $data['episode'],
            'server' => $data['linkserver']
        ];
        Episode::insert($episode);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect('/add-episode/' . $data['movie_id']);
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
        $getLinkMovie = LinkMovie::orderBy('linkmovie_id', 'DESC')->pluck('linkmovie_title', 'linkmovie_id');
        $listMovie = Movie::orderBy('created_at', 'DESC')->pluck('movie_title', 'movie_id');
        $episode = Episode::where('episode_id', $id)->first();

        return view('admin.episode.create', [
            'listMovie' => $listMovie,
            'episode' => $episode,
            'getLinkMovie' => $getLinkMovie,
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
        $validation = $request->validate([
            'link' => 'required',
            'episode' => 'required',
        ], [
            'link.required' => 'Chưa nhập link',
            'episode.required' => 'Chưa nhập tập phim',
        ]);
        $episode = Episode::find($id);
        $episode->episode_link = $data['link'];
        $episode->movie_id = $data['movie_id'];
        $episode->episode = $data['episode'];
        $episode->server = $data['linkserver'];
        $episode->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect('/add-episode/' . $data['movie_id']);
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        Episode::where('episode_id', $id)->delete();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect('/add-episode/' . $id);
    }

    public function selectEpisode()
    {
        $id = $_GET['id'];
        $getMovie = Movie::where('movie_id', $id)->first();
        $htmlOutput = ' <option value=""> --- Chọn tập phim --- </option>';
        if ($getMovie->movie_about == 'phimbo') {
            for ($i = 1; $i <= $getMovie->sotap; $i++) {
                $htmlOutput .= '<option value="' . $i . '"> ' . $i . ' </option>';
            }
        } else {
            $htmlOutput .= ' <option value="HD"> HD </option>
            <option value="FullHD"> FullHD </option>
            <option value="Cam"> Cam </option>
            <option value="HDCam"> HDCam</option>';
        }

        echo $htmlOutput;
    }

    public function addEpisode($id)
    {
        $getLinkMovie = LinkMovie::orderBy('linkmovie_id', 'DESC')->pluck('linkmovie_title', 'linkmovie_id');
        $getMovie = Movie::where('movie_id', $id)->first();
        $getListEpisode = Episode::with('movie')
            ->where('movie_id', $id)
            ->orderBy('episode', 'DESC')
            ->get();
        return view('admin.episode.addepisode', [
            'listEpisode' => $getListEpisode,
            'getMovie' => $getMovie,
            'getLinkMovie' => $getLinkMovie,
        ]);
    }
}