<?php

namespace App\Http\Controllers;

use App\Models\Category;
use Illuminate\Http\Request;

class CategoryController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $listCategory = Category::orderBy('category_position', 'ASC')->get();
        return view('admin.category.list', [
            'listCategory' => $listCategory,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listCategory = Category::all();
        return view('admin.category.create', [
            'listCategory' => $listCategory,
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
        ], [
            'title.required' => 'Chưa nhập tên thể loại',
            'description.required' => 'Chưa nhập miêu tả',
            'status.required' => 'Chưa nhập trạng thái',
            'slug.required' => 'Chưa nhập slug',
        ]);
        $category = [
            'category_title' => $data['title'],
            'category_description' => $data['description'],
            'category_status' => $data['status'],
            'category_slug' => $data['slug'],
        ];
        Category::insert($category);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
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
        $listCategory = Category::all();
        $category = Category::where('category_id', $id)->first();
        return view('admin.category.create', [
            'listCategory' => $listCategory,
            'category' => $category,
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
        $category = [
            'category_title' => $data['title'],
            'category_description' => $data['description'],
            'category_status' => $data['status'],
            'category_slug' => $data['slug'],
        ];
        Category::where('category_id', $id)->update($category);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('category.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        Category::where('category_id', $id)->delete();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('category.index');
    }

    public function sortCategory(Request $request)
    {
        $data = $request->all();
        foreach ($data['arrId'] as $key => $value) {
            $getCategory = Category::where('category_id', $value);
            $getCategory->update(['category_position' => $key]);
        }
    }
}