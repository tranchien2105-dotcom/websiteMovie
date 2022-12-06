@extends('admin.app')
@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header"> Quốc gia </div>

                <div class="card-body">
                    @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        {{ session('status') }}
                    </div>
                    @endif
                    @if (isset($country))
                    {!! Form::open(['route' => ['country.update', $country->country_id], 'method'=>'PUT']) !!}
                    @else
                    {!! Form::open(['route' =>'country.store', 'method'=>'POST']) !!}
                    @endif

                    <div class="form-group">
                        {!! Form::label('title', 'Tiêu đề', []) !!}
                        {!! Form::text('title', isset($country) ? $country->country_title : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'slug', 'onkeyup'=>'changeToSlug()']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('slug', 'Slug', []) !!}
                        {!! Form::text('slug', isset($country) ? $country->country_slug : '',['class'=>'form-control', 'id'=>'convert_slug']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('description', 'Miêu tả', []) !!}
                        {!! Form::textarea('description', isset($country) ? $country->country_description : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'country_desctipion']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('status', 'Hiển thị', []) !!}
                        {!! Form::select('status', ['1' => 'Hiển thị', '0' => 'Ẩn'], isset($country) ? $country->country_status : '', ['class' => 'form-control']) !!}
                    </div>
                    @if (!isset($country))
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
            <tbody>
                @foreach ($listCountry as $index => $countries)
                <tr>
                    <th scope="row">{{$index}}</th>
                    <td>{{$countries->country_title}}</td>
                    <td>{{$countries->country_description}}</td>
                    <td>@if ($countries->country_status == 1)
                        <span style="color:green"> Hiển thị</span>
                        @else
                        <span style="color:red"> Ẩn </span>
                        @endif
                    </td>
                    <td style="text-align:center">
                        {!! Form::open(['route' => ['country.destroy', $countries->country_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                        {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                        <a href="{{route('country.edit', $countries->country_id)}}" class="btn btn-info ml-2">Sửa</a>
                        {!! Form::close() !!}
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

    </div>
</div>
@endsection