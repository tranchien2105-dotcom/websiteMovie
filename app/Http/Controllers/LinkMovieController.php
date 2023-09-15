<?php

namespace App\Http\Controllers;

use App\Models\LinkMovie;
use Illuminate\Http\Request;

class LinkMovieController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $listLink = LinkMovie::orderBy('linkmovie_id', 'DESC')->get();
        return view('admin.linkmovie.list', compact('listLink'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('admin.linkmovie.create');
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
        ], [
            'title.required' => 'Chưa nhập tên link',
            'description.required' => 'Chưa nhập miêu tả',
            'status.required' => 'Chưa nhập trạng thái',
        ]);
        $linkMovie = new LinkMovie();
        $linkMovie->linkmovie_title = $data['title'];
        $linkMovie->linkmovie_description = $data['description'];
        $linkMovie->linkmovie_status = $data['status'];
        $linkMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('linkmovie.index');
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
        $link = LinkMovie::where('linkmovie_id', $id)->first();
        return view('admin.linkmovie.create', [
            'link' => $link,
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
            'title' => 'required|max:255',
            'description' => 'required',
            'status' => 'required',
        ], [
            'title.required' => 'Chưa nhập tên link',
            'description.required' => 'Chưa nhập miêu tả',
            'status.required' => 'Chưa nhập trạng thái',
        ]);
        $link = [
            'linkmovie_title' => $data['title'],
            'linkmovie_description' => $data['description'],
            'linkmovie_status' => $data['status'],
        ];
        LinkMovie::where('linkmovie_id', $id)->update($link);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('linkmovie.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        LinkMovie::where('linkmovie_id', $id)->delete();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('linkmovie.index');
    }
}