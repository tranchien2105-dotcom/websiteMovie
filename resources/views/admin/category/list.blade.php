@extends('admin.app')
@section('content')
<div class="container">
    <div class="mt-3">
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
                    <th scope="row">{{$index}}</th>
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