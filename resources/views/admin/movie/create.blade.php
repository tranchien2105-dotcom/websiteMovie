@extends('admin.app')
@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header"> Phim </div>

                <div class="card-body">
                    @if (session('status'))
                    <div class="alert alert-success" role="alert">
                        {{ session('status') }}
                    </div>
                    @endif
                    @if (isset($movie))
                    {!! Form::open(['route' => ['movie.update', $movie->movie_id], 'method'=>'PUT', 'enctype' => 'multipart/form-data']) !!}
                    @else
                    {!! Form::open(['route' =>'movie.store', 'method'=>'POST', 'enctype' => 'multipart/form-data']) !!}
                    @endif
                    <div class="form-group">
                        {!! Form::label('image', 'Hình ảnh', []) !!}
                        {!! Form::file('image',['class' => 'form-control-file'] ) !!}
                        @if(isset($movie))
                        <img width="20%" src="{{asset($movie->movie_image)}}" alt="">
                        @endif
                    </div>
                    <div class="form-group">
                        {!! Form::label('title', 'Tiêu đề', []) !!}
                        {!! Form::text('title', isset($movie) ? $movie->movie_title : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'slug', 'onkeyup'=>'changeToSlug()']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('title_en', 'Tiêu đề tiếng anh', []) !!}
                        {!! Form::text('title_en', isset($movie) ? $movie->movie_en : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('sotap', 'Số tập', []) !!}
                        {!! Form::number('sotap', isset($movie) ? $movie->sotap : '',['class'=>'form-control', 'placeholder' =>'Nhập số tập']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('slug', 'Slug', []) !!}
                        {!! Form::text('slug', isset($movie) ? $movie->movie_slug : '',['class'=>'form-control', 'id'=>'convert_slug']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('trailer', 'Trailer', []) !!}
                        {!! Form::text('trailer', isset($movie) ? $movie->movie_trailer : '',['class'=>'form-control']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('description', 'Miêu tả', []) !!}
                        {!! Form::textarea('description', isset($movie) ? $movie->movie_description : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'movie_desctipion']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('tags', 'Từ khóa', []) !!}
                        {!! Form::textarea('tags', isset($movie) ? $movie->movie_tags : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('category', 'Danh mục', []) !!}
                        {!! Form::select('category', $listCategory, isset($movie) ? $movie->category_id : '', ['class' => 'form-control']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('genre', 'Thể loại', []) !!} </br>
                        <!-- {!! Form::select('genre', $listGenre, isset($movie) ? $movie->movie_status : '', ['class' => 'form-control']) !!} -->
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
                        {!! Form::select('country',$listCountry, isset($movie) ? $movie->country_id : '', ['class' => 'form-control']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('time', 'Thời lượng', []) !!}
                        {!! Form::text('time', isset($movie) ? $movie->movie_time : '',['class'=>'form-control']) !!}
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
                        {!! Form::select('resolution', ['0' => 'HD', '1' => 'SD','2' => 'HDCam','3' => 'Cam','4' => 'FullHD','5'=>'Trailer'], isset($movie) ? $movie->movie_resolution : '', ['class' => 'form-control']) !!}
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
                <th>Tiêu đề</th>
                <th>Hình ảnh</th>
                <th>Định dạng</th>
                <th>Phụ đề</th>
                <th>Độ Hot</th>
                <th>Thuộc phim</th>
                <th>Danh mục</th>
                <th>Thể loại</th>
                <th>Quốc gia</th>
                <th>Số tập</th>
                <th>Thời lượng</th>
                <th>Trạng thái</th>
                <th>Năm phim </th>
                <th>Season </th>
                <th>Ngày tạo</th>
                <th>Chức năng</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($listMovie as $index => $movies)
            <tr>
                <th>{{$index}}</th>
                <td style="width:15%">{{$movies->movie_title}}</td>
                <td><img width="100px" src="{{asset($movies->movie_image)}}"></td>
                <td>@if ($movies->movie_resolution == 0)
                    <span style="color:red"> HD </span>
                    @elseif ($movies->movie_resolution == 1)
                    <span style="color:red"> SD </span>
                    @elseif ($movies->movie_resolution == 2)
                    <span style="color:red"> HDCam </span>
                    @elseif ($movies->movie_resolution == 3)
                    <span style="color:red"> Cam </span>
                    @elseif ($movies->movie_resolution == 4)
                    <span style="color:red"> FullHD </span>
                    @elseif ($movies->movie_resolution == 5)
                    <span style="color:red"> Trailer </span>
                    @endif
                </td>
                <td>@if ($movies->movie_subtitle == 1)
                    <span> Phụ đề </span>
                    @else
                    <span> Thuyết minh </span>
                    @endif
                </td>
                <td>@if ($movies->movie_hot == 1)
                    <span style="color:red"> Hot </span>
                    @else
                    <span> Không </span>
                    @endif
                </td>
                <td>@if ($movies->movie_about == 'phimle')
                    <span> Phim lẻ </span>
                    @else
                    <span> Phim bộ </span>
                    @endif
                </td>
                <td>{{$movies->category->category_title}}</td>
                <td>
                    @foreach ($movies->movie_genre as $genre)
                    <span class="badge badge-dark">{{$genre->genre_title}}</span>
                    @endforeach
                </td>
                <td>{{$movies->country->country_title}}</td>
                <td>{{$movies->sotap}}</td>
                <td>{{$movies->movie_time}}</td>
                <td>@if ($movies->movie_status == 1)
                    <span style="color:green"> Hiển thị</span>
                    @else
                    <span style="color:red"> Ẩn </span>
                    @endif
                </td>
                <td>
                    {!! Form::selectYear('year', 2000, 2022, isset($movies->movie_year) ? $movies->movie_year : '',['class'=> 'select-year','id' => $movies->movie_id] ) !!}
                </td>
                <td>
                    <form method="POST">
                        {!! Form::selectRange('season', 0, 20, isset($movies->movie_season) ? $movies->movie_season : '',['class'=> 'select-season', 'id' => $movies->movie_id] ) !!}
                    </form>
                </td>
                <td>{{ $movies->created_at->format('Y-m-d') }}</td>
                <td style="text-align:center">
                    {!! Form::open(['route' => ['movie.destroy', $movies->movie_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                    {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                    <a href="{{route('movie.edit', $movies->movie_id)}}" class="btn btn-info">Sửa</a>
                    {!! Form::close() !!}
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>

</div>
@endsection