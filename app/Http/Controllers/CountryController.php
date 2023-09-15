<?php

namespace App\Http\Controllers;

use App\Models\Country;
use Illuminate\Http\Request;

class CountryController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $listCountry = Country::all();
        return view('admin.country.list', [
            'listCountry' => $listCountry,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listCountry = Country::all();
        return view('admin.country.create', [
            'listCountry' => $listCountry,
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
        $category = [
            'category_title' => $data['title'],
            'category_description' => $data['description'],
            'category_status'   => $data['status'],
            'category_slug'     => $data['slug'],
        ];
        $country = [
            'country_title' => $data['title'],
            'country_description' => $data['description'],
            'country_status'   => $data['status'],
            'country_slug'     => $data['slug'],
        ];
        Country::insert($country);
        return redirect()->route('country.index');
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
        $listCountry = Country::all();
        $country = Country::where('country_id', $id)->first();
        return view('admin.country.create', [
            'listCountry' => $listCountry,
            'country' => $country,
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
        $country = [
            'country_title' => $data['title'],
            'country_description' => $data['description'],
            'country_status'   => $data['status'],
            'country_slug'     => $data['slug'],
        ];
        Country::where('country_id', $id)->update($country);
        return redirect()->route('country.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        Country::where('country_id', $id)->delete();
        return redirect()->route('country.index');
    }
}
