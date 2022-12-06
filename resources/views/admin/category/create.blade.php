@extends('admin.app')
@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header"> Danh mục </div>

                <div class="card-body">
                    @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        {{ session('status') }}
                    </div>
                    @endif
                    @if (isset($category))
                    {!! Form::open(['route' => ['category.update', $category->category_id], 'method'=>'PUT']) !!}
                    @else
                    {!! Form::open(['route' =>'category.store', 'method'=>'POST']) !!}
                    @endif

                    <div class="form-group">
                        {!! Form::label('title', 'Tiêu đề', []) !!}
                        {!! Form::text('title', isset($category) ? $category->category_title : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'slug', 'onkeyup'=>'changeToSlug()']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('slug', 'Slug', []) !!}
                        {!! Form::text('slug', isset($category) ? $category->category_slug : '',['class'=>'form-control', 'id'=>'convert_slug']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('description', 'Miêu tả', []) !!}
                        {!! Form::textarea('description', isset($category) ? $category->category_description : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'category_desctipion']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('status', 'Hiển thị', []) !!}
                        {!! Form::select('status', ['1' => 'Hiển thị', '0' => 'Ẩn'], isset($category) ? $category->category_status : '', ['class' => 'form-control']) !!}
                    </div>
                    @if (!isset($category))
                    <div class="text-center">
                        {!! Form::submit('Thêm dữ liệu',['class'=>'btn btn-success']) !!}
                    </div>
                    @else
                    <div class="text-center">
                        {!! Form::submit('Cập nhật',['class'=>'btn btn-success']) !!}
                    </div>
                    @endif
                    {!! Form::close() !!}
                </div>
            </div>
        </div>
    </div>
    <div class="content mt-3">
        <table class="table" id="myTable">
            <thead>
                <tr>
                    <th>Stt</th>
                    <th>Tiêu đề</th>
                    <th>Nội dung</th>
                    <th>Trạng thái</th>
                    <th></th>
                </tr>
            </thead>
            <tbody id="sort-table-category">
                @foreach ($listCategory as $index => $categories)
                <tr id="{{$categories->category_id}}">
                    <th scope="row">{{$categories->category_position}}</th>
                    <td>{{$categories->category_title}}</td>
                    <td>{{$categories->category_description}}</td>
                    <td>@if ($categories->category_status == 1)
                        <span style="color:green"> Hiển thị</span>
                        @else
                        <span style="color:red"> Ẩn </span>
                        @endif
                    </td>
                    <td style="text-align:center">
                        {!! Form::open(['route' => ['category.destroy', $categories->category_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                        {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                        <a href="{{route('category.edit', $categories->category_id)}}" class="btn btn-info">Sửa</a>
                        {!! Form::close() !!}
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

    </div>
</div>
@endsection