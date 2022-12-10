@extends('admin.app')
@section('content')

<div class="content mt-3" style="margin:5px">
    <table class="table" id="myTable">
        <thead>
            <tr>
                <th>Stt</th>
                <th>Tên phim</th>
                <th>Hình ảnh phim</th>
                <th>Tập phim </th>
                <th>Link phim</th>
                <th>Quản lý</th>

            </tr>
        </thead>
        <tbody>
            @foreach ($listEpisode as $index => $episode)
            <tr>
                <th>{{$index}}</th>
                <td>{{$episode->movie->movie_title}}</td>
                <td><img width="70%" src="{{asset($episode->movie->movie_image)}}" alt=""></td>
                <td>{{$episode->episode}}</td>
                <td style="width:20%">{!! $episode->episode_link !!}</td>
                <td style="text-align:center">
                    {!! Form::open(['route' => ['episode.destroy', $episode->episode_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                    {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                    <a href="{{route('episode.edit', $episode->episode_id)}}" class="btn btn-info">Sửa</a>
                    {!! Form::close() !!}
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>

</div>
@endsection