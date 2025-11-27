@extends('admin.app')
@section('content')
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-12">
                <div class="card">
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
                        @if (isset($movie))
                            {!! Form::open(['route' => ['movie.update', $movie->movie_id], 'method' => 'PUT', 'enctype' => 'multipart/form-data']) !!}
                        @else
                            {!! Form::open(['route' => 'movie.store', 'method' => 'POST', 'enctype' => 'multipart/form-data']) !!}
                        @endif
                        <div class="form-group">
                            {!! Form::label('image', 'Hình ảnh', []) !!}
                            {!! Form::file('image', ['class' => 'form-control-file']) !!}
                            @if(isset($movie))
                                <img width="20%" src="{{asset($movie->movie_image)}}" alt="">
                            @endif
                        </div>
                        @if(isset($movie))
                            <div class="form-group">
                                @foreach($movie->episode as $ep)
                                    <a href="javascript:void(0);" class="show-video badge badge-danger"
                                        data-movie_video_id="{{ $ep->movie_id }}" data-episode_id="{{ $ep->episode_id }}"
                                        style="margin: 2px 2px 2px 0; display: inline-block;">
                                        {{ $ep->episode }}
                                    </a>
                                @endforeach
                            </div>
                        @endif
                        <div class="form-group">
                            {!! Form::label('title', 'Tiêu đề', []) !!}
                            {!! Form::text('title', isset($movie) ? $movie->movie_title : '', ['class' => 'form-control', 'placeholder' => 'Nhập dữ liệu', 'id' => 'slug', 'onkeyup' => 'changeToSlug()']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('title_en', 'Tiêu đề tiếng anh', []) !!}
                            {!! Form::text('title_en', isset($movie) ? $movie->movie_en : '', ['class' => 'form-control', 'placeholder' => 'Nhập dữ liệu']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('sotap', 'Số tập', []) !!}
                            {!! Form::number('sotap', isset($movie) ? $movie->sotap : '', ['class' => 'form-control', 'placeholder' => 'Nhập số tập']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('slug', 'Slug', []) !!}
                            {!! Form::text('slug', isset($movie) ? $movie->movie_slug : '', ['class' => 'form-control', 'id' => 'convert_slug']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('trailer', 'Trailer', []) !!}
                            {!! Form::text('trailer', isset($movie) ? $movie->movie_trailer : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('description', 'Miêu tả', []) !!}
                            {!! Form::textarea('description', isset($movie) ? $movie->movie_description : '', ['style' => 'resize:none', 'class' => 'form-control', 'placeholder' => 'Nhập dữ liệu', 'id' => 'movie_desctipion']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('tags', 'Từ khóa', []) !!}
                            {!! Form::textarea('tags', isset($movie) ? $movie->movie_tags : '', ['style' => 'resize:none', 'class' => 'form-control', 'placeholder' => 'Nhập dữ liệu']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('category', 'Danh mục', []) !!} </br>

                            @foreach ($listCategory as $category)
                                @if (isset($movie))
                                    {!! Form::checkbox('category[]', $category->category_id, isset($getCategoryMovie) && $getCategoryMovie->contains($category->category_id) ? true : false) !!}
                                @else
                                    {!! Form::checkbox('category[]', $category->category_id, '') !!}
                                @endif
                                {!! Form::label('category', $category->category_title) !!}
                                &nbsp; &nbsp
                            @endforeach
                        </div>
                        <div class="form-group">
                            {!! Form::label('genre', 'Thể loại', []) !!} </br>

                            @foreach ($listGenre as $genre)
                                @if (isset($movie))
                                    {!! Form::checkbox('genre[]', $genre->genre_id, isset($getGenreMovie) && $getGenreMovie->contains($genre->genre_id) == $genre->genre_id ? true : false) !!}
                                @else
                                    {!! Form::checkbox('genre[]', $genre->genre_id, '') !!}
                                @endif
                                {!! Form::label('genre', $genre->genre_title) !!}
                                &nbsp; &nbsp
                            @endforeach
                        </div>
                        <div class="form-group">
                            {!! Form::label('country', 'Quốc gia', []) !!}
                            {!! Form::select('country', $listCountry, isset($movie) ? $movie->country_id : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('time', 'Thời lượng', []) !!}
                            {!! Form::text('time', isset($movie) ? $movie->movie_time : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('hot', 'Phim hot', []) !!}
                            {!! Form::select('hot', ['1' => 'Hot', '0' => 'Không'], isset($movie) ? $movie->movie_hot : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('about', 'Thuộc phim', []) !!}
                            {!! Form::select('about', ['phimle' => 'Phim Lẻ', 'phimbo' => 'Phim Bộ'], isset($movie) ? $movie->movie_about : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('resolution', 'Định dạng', []) !!}
                            {!! Form::select('resolution', ['0' => 'HD', '1' => 'SD', '2' => 'HDCam', '3' => 'Cam', '4' => 'FullHD', '5' => 'Trailer'], isset($movie) ? $movie->movie_resolution : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('subtitle', 'Phụ đề', []) !!}
                            {!! Form::select('subtitle', ['0' => 'Phụ đề', '1' => 'Thuyết minh'], isset($movie) ? $movie->movie_subtitle : '', ['class' => 'form-control']) !!}
                        </div>
                        <div class="form-group">
                            {!! Form::label('status', 'Hiển thị', []) !!}
                            {!! Form::select('status', ['1' => 'Hiển thị', '0' => 'Ẩn'], isset($movie) ? $movie->movie_status : '', ['class' => 'form-control']) !!}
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