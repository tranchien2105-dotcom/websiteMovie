@extends('admin.app')
@section('content')

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header"> Tập Phim </div>
                <div class="card-body">
                    @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        {{ session('status') }}
                    </div>
                    @endif
                    @if (isset($episode))
                    {!! Form::open(['route' => ['episode.update', $episode->episode_id], 'method'=>'PUT', 'enctype' => 'multipart/form-data']) !!}
                    @else
                    {!! Form::open(['route' =>'episode.store', 'method'=>'POST', 'enctype' => 'multipart/form-data']) !!}
                    @endif

                    <div class="form-group">
                        {!! Form::label('movie_title','Phim',[]) !!}
                        {!! Form::text('movie_title', isset($getMovie) ? $getMovie->movie_title : '', ['class'=>'form-control', 'readonly']) !!}
                        {!! Form::hidden('movie_id', isset($getMovie) ? $getMovie->movie_id: '') !!} 
                    </div>
                    <div class="form-group">
                        {!! Form::label('link','Link phim',[]) !!}
                        {!! Form::text('link', isset($episode) ? $episode->episode_link : '', ['class'=>'form-control']) !!}
                    </div>
                    @if(isset($movie))
                    <div class="form-group">
                        {!! Form::label('episode','Tập phim',[]) !!}
                        {!! Form::number('episode', isset($episode) ? $episode->episode : '', ['class' => 'form-control', isset($episode) ? 'readonly' : '']) !!}
                    </div>
                    @else
                    <div class="form-group">
                        {!! Form::label('episode','Tập phim',[]) !!}
                        {!! Form::selectRange('episode', 1, $getMovie->sotap, $getMovie->sotap, ['class'=>'form-control']) !!}
                    </div>
                    @endif
                    <div class="form-group">
                        {!! Form::label('linkserver', 'Server phim', []) !!}
                        {!! Form::select('linkserver', $getLinkMovie, '', ['class' => 'form-control']) !!}
                    </div>
                    @if (!isset($movie))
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
</div>

<div class="content mt-3" style="margin:5px">
    <table class="table" id="myTable">
        <thead>
            <tr>
                <th>Stt</th>
                <th>Tên phim</th>
                <th>Hình ảnh phim</th>
                <th>Tập phim </th>
                <th>Link phim</th>
                <th>Server</th>
                <th>Quản lý</th>

            </tr>
        </thead>
        <tbody>
            @foreach ($listEpisode as $index => $episode)
            <tr>
                <th>{{$index}}</th>
                <td>{{$episode->movie->movie_title}}</td>
                <td><img width="70%" src="{{asset($episode->movie->movie_image)}}"></td>
                <td class="text-center">{{$episode->episode}}</td>
                <td>{!! $episode->episode_link !!}</td>
                <td>
                    @foreach ($getLinkMovie as $key => $linkmovie)
                        @if($episode->server == $key)
                            {{ $linkmovie }}
                        @endif
                    @endforeach
                </td>
                <td width="15%">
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