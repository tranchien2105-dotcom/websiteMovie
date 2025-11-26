@extends('admin.app')
@section('content')
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <a href="{{ route('episode.index') }}" class="btn btn-primary">Liệt kê danh sách</a>
                    <div class="card-header"> Tập Phim </div>
                    @if ($errors->any())
                        <div class="alert alert-danger">
                            <ul>
                                @foreach ($errors->all() as $error)
                                    <li>{{ $error }}</li>
                                @endforeach
                            </ul>
                        </div>
                    @endif


                    <div class="card-body">
                        @if (session('status'))
                            <div class="alert alert-success" role="alert">
                                {{ session('status') }}
                            </div>
                        @endif
                        @if (isset($episode))
                            {!! Form::open([
                                'route' => ['episode.update', $episode->episode_id],
                                'method' => 'PUT',
                                'enctype' => 'multipart/form-data',
                            ]) !!}
                        @else
                            {!! Form::open(['route' => 'episode.store', 'method' => 'POST', 'enctype' => 'multipart/form-data']) !!}
                        @endif

                        <div class="form-group">
                            {!! Form::label('movie', 'Chọn phim', []) !!}
                            {!! Form::select(
                                'movie_id',
                                ['0' => 'Chọn phim', 'Phim mới' => $listMovie],
                                isset($episode) ? $episode->movie_id : '',
                                ['class' => 'form-control select-movie'],
                            ) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('link', 'Link phim', []) !!}
                            {!! Form::text('link', isset($episode) ? $episode->episode_link : '', ['class' => 'form-control']) !!}
                        </div>
                        @if (isset($movie))
                            <div class="form-group">
                                {!! Form::label('episode', 'Tập phim', []) !!}
                                {!! Form::number('episode', isset($episode) ? $episode->episode : '', [
                                    'class' => 'form-control',
                                    isset($episode) ? 'readonly' : '',
                                ]) !!}
                            </div>
                        @else
                            <div class="form-group">
                                {!! Form::label('episode', 'Tập phim', []) !!}
                                <select name="episode" id="show_movie" class="form-control">

                                </select>
                            </div>
                        @endif
                        <div class="form-group">
                            {!! Form::label('linkserver', 'Server phim', []) !!}
                            {!! Form::select('linkserver', $getLinkMovie, $episode->server, ['class' => 'form-control']) !!}
                        </div>
                        @if (!isset($movie))
                            <div class="text-center">
                                {!! Form::submit('Thêm dữ liệu', ['class' => 'btn btn-success']) !!}
                            </div>
                        @else
                            <div class="text-center">
                                {!! Form::submit('Cập nhật', ['class' => 'btn btn-success']) !!}
                            </div>
                        @endif
                        {!! Form::close() !!}
                    </div>
                </div>
            </div>
        </div>
    </div>

@endsection
