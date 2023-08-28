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
                @foreach ($listGenre as $index => $genres)
                <tr>
                    <th scope="row">{{$index}}</th>
                    <td>{{$genres->genre_title}}</td>
                    <td>{{$genres->genre_description}}</td>
                    <td>@if ($genres->genre_status == 1)
                        <span style="color:green"> Hiển thị</span>
                        @else
                        <span style="color:red"> Ẩn </span>
                        @endif
                    </td>
                    <td style="text-align:center">
                        {!! Form::open(['route' => ['genre.destroy', $genres->genre_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                        {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                        <a href="{{route('genre.edit', $genres->genre_id)}}" class="btn btn-info ml-2">Sửa</a>
                        {!! Form::close() !!}
                    
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

    </div>

@endsection