@extends('admin.app')
@section('content')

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