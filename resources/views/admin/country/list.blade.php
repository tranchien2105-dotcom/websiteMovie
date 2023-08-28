@extends('admin.app')
@section('content')

 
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

@endsection