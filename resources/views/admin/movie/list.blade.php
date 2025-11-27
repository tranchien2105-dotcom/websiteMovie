@extends('admin.app')
@section('content')

    <style>
        .table-responsive-custom {
            width: 100%;
            overflow-x: auto;
            white-space: nowrap;
            -webkit-overflow-scrolling: touch;
            padding-bottom: 10px;
        }

        .table-responsive-custom table {
            min-width: 1400px;
            /* giảm rộng bảng */
        }

        /* Riêng cột hình ảnh không ép ngang */
        .no-nowrap {
            white-space: normal !important;
        }

        .content {
            margin-left: 0px !important;
        }

        /* ẨN BỚT CÁC CỘT CHO GỌN */
        .col-hide {
            display: none;
        }

        .form-control {
            width: auto !important;
        }
        
    </style>

    <div class="content mt-3">
        <div class="table-responsive-custom">

            <table class="table" id="myTable">
                <thead>
                    <tr>
                        <th>Stt</th>
                        <th>Tiêu đề</th>
                        <th>Hình ảnh</th>
                        <th class="col-hide">Định dạng</th>
                        <th>Phụ đề</th>
                        <th>Hot</th>
                        <th>Thuộc phim</th>
                        <th>Danh mục</th>
                        <th>Quốc gia</th>
                        <th class="col-hide">Số tập</th>
                        <th class="col-hide">Thời lượng</th>
                        <th>Trạng thái</th>
                        <th>Năm</th>
                        <th class="col-hide">Season</th>
                        <th class="col-hide">Ngày tạo</th>
                        <th>Lượt xem</th>
                        <th>Chức năng</th>
                    </tr>
                </thead>

                <tbody id="sort-table-category">
                    @foreach ($listMovie as $index => $movies)
                        <tr>
                            <th>{{$index}}</th>

                            <td style="width:10%"> <a
                                    href="{{route('movie.edit', $movies->movie_id)}}">{{$movies->movie_title}}</a></td>

                            <td class="no-nowrap" style="width:220px">
                                <img width="150px" src="{{asset($movies->movie_image)}}">

                                <input style="width:100%; margin-top:5px" data-movie_id="{{$movies->movie_id}}"
                                    id="file-{{$movies->movie_id}}" type="file" name="imageMovie"
                                    class="mt-2 form-control-file image-movie" accept="image/*">

                                <a style="margin-top:5px; width:100%;" href="{{route('addEpisode', [$movies->movie_id])}}"
                                    class="btn btn-success mt-2">Thêm tập</a>

                                <form action="{{ route('leechEpisodeStore', $movies->movie_slug) }}" method="POST">
                                    @csrf
                                    <input style="margin-top:5px; width:100%;" class="btn btn-info" type="submit"
                                        value="Thêm tập OPhim">
                                </form>
                            </td>

                            <td class="col-hide">
                                @php
                                    $options = ['0' => 'HD', '1' => 'SD', '2' => 'HDCam', '3' => 'Cam', '4' => 'FullHD', '5' => 'Trailer'];
                                @endphp
                                <select style="color:red" class="form-control movie_resolution" id="{{$movies->movie_id}}">
                                    @foreach($options as $key => $resolution)
                                        <option {{ $movies->movie_resolution == $key ? 'selected' : '' }} value="{{ $key }}"
                                            style="color:green">{{ $resolution }}</option>
                                    @endforeach
                                </select>
                            </td>

                            <td>
                                <select class="form-control movie_subtitle" id="{{$movies->movie_id}}">
                                    <option value="0" {{ $movies->movie_subtitle == 0 ? 'selected' : '' }}>Thuyết minh</option>
                                    <option value="1" {{ $movies->movie_subtitle == 1 ? 'selected' : '' }}>Phụ đề</option>
                                </select>
                            </td>

                            <td>
                                <select class="form-control movie_hot" id="{{$movies->movie_id}}">
                                    <option value="1" {{ $movies->movie_hot == 1 ? 'selected' : '' }}>Hot</option>
                                    <option value="0" {{ $movies->movie_hot == 0 ? 'selected' : '' }}>Không</option>
                                </select>
                            </td>

                            <td>
                                <select class="form-control movie-about" id="{{$movies->movie_id}}">
                                    <option value="phimbo" {{ $movies->movie_about == 'phimbo' ? 'selected' : '' }}>Phim bộ
                                    </option>
                                    <option value="phimle" {{ $movies->movie_about == 'phimle' ? 'selected' : '' }}>Phim lẻ
                                    </option>
                                </select>
                            </td>

                            <td style="width:6%">
                                {!! Form::select('category', $listCategory, $movies->category->category_id, ['class' => 'form-control category_choose', 'id' => $movies->movie_id]) !!}
                            </td>


                            <td style="width:6%">
                                {!! Form::select('country', $listCountry, $movies->country->country_id, ['class' => 'form-control country_choose', 'id' => $movies->movie_id]) !!}
                            </td>

                            <td class="col-hide">{{$movies->episode_count}} / {{$movies->sotap}}</td>
                            <td class="col-hide">{{$movies->movie_time}}</td>

                            <td>
                                <select class="form-control movie-status" id="{{$movies->movie_id}}">
                                    <option value="1" {{ $movies->movie_status == 1 ? 'selected' : '' }}>Hiển thị</option>
                                    <option value="0" {{ $movies->movie_status == 0 ? 'selected' : '' }}>Ẩn</option>
                                </select>
                            </td>

                            <td>
                                {!! Form::selectYear('year', 2000, 2025, $movies->movie_year, ['class' => 'select-year', 'id' => $movies->movie_id]) !!}
                            </td>

                            <td class="col-hide">
                                {!! Form::selectRange('season', 0, 20, $movies->movie_season, ['class' => 'select-season', 'id' => $movies->movie_id]) !!}
                            </td>

                            <td class="col-hide">{{ $movies->created_at->format('Y-m-d') }}</td>

                            <td>{{ $movies->movie_count_views }}</td>

                            <td style="text-align:center; width:100px">
                                {!! Form::open(['route' => ['movie.destroy', $movies->movie_id], 'method' => 'DELETE', 'onsubmit' => 'return confirm("Bạn có chắc muốn xóa?")']) !!}
                                {!! Form::submit('Xoá', ['class' => 'btn btn-danger']) !!}
                                <a href="{{route('movie.edit', $movies->movie_id)}}" class="btn btn-info">Sửa</a>
                                {!! Form::close() !!}
                            </td>

                        </tr>
                    @endforeach
                </tbody>
            </table>

        </div>
    </div>
@endsection