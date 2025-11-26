@extends('admin.app')
@section('content')

<div class="content mt-3" style="margin:5px; overflow-x:auto;">
      <!-- Modal -->
      <div class="modal fade" id="video_modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="video_title"></h5>
              <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
              </button>
            </div>
            <div class="modal-body">
              <p id="video_description"></p>
              <p id="video_link"></p>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-danger" data-dismiss="modal">Đóng</button>
            </div>
          </div>
        </div>
      </div>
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
                <th>Lượt xem</th>
                <th>Chức năng</th>
            </tr>
        </thead>
        <tbody id="sort-table-category">
            @foreach ($listMovie as $index => $movies)
            <tr>
                <th>{{$index}}</th>
                <td style="width:7%">{{$movies->movie_title}}</td>
                <td><img width="150px" src="{{asset($movies->movie_image)}}">
                    <input style="width:100%; margin-top:5px" data-movie_id= "{{$movies->movie_id }}" id="file-{{$movies->movie_id}}" type="file" name="imageMovie" class="mt-2 form-control-file image-movie" accept="image/*">
                    <a style="margin-top:5px; width:100%;" href="{{route('addEpisode',[$movies->movie_id])}}" class="btn btn-success mt-2">Thêm tập</a> 
                    <form action="{{ route('leechEpisodeStore', $movies->movie_slug) }}" method="POST">
                        @csrf
                        <input style="margin-top:5px; width:100%;" class="btn btn-info" type="submit" value="Thêm tập OPhim" class="btn btn-success">
                    </form>
                    
                    @foreach($movies->episode as $key => $ep)
                        <a style="cursor:pointer;" class="show-video" data-movie_video_id="{{ $ep->movie_id }}" data-episode_id="{{ $ep->episode_id }}"><span style="margin-top:5px" class="badge badge-danger">{{$ep->episode}}</span></a>
                     @endforeach
                    
                    
                </td>
                <td class="col-sm-1">
                    @php
                        $options = array('0' => 'HD', '1' => 'SD', '2' => 'HDCam', '3' => 'Cam', '4' => 'FullHD', '5' => 'Trailer');
                    @endphp
                    <select style="color:red" class="form-control movie_resolution" id="{{$movies->movie_id}}">
                        @foreach($options as $key => $resolution)
                            <option {{ $movies->movie_resolution == $key ? 'selected' : '' }} value="{{ $key }}" style="color:green">{{ $resolution }}</option>
                        @endforeach
                  </select>
                </td>
                <td class="col-sm-1">
                  <select style="color:#c61aff" class="form-control movie_subtitle" id="{{$movies->movie_id}}">
                        @if($movies->movie_subtitle == 0)
                            <option selected value="0" style="color:#e6e600">Thuyết minh</option>
                            <option value="1" style="color:#3333cc">Phụ đề</option>
                        @else
                            <option value="0" style="color:#e6e600">Thuyết minh</option>
                            <option selected value="1" style="color:#3333cc">Phụ đề</option>
                        @endif
                  </select>
                </td>
                <td class="col-sm-1">
                  <select style="color:red" class="form-control movie_hot" id="{{$movies->movie_id}}">
                        @if($movies->movie_hot == 1)
                            <option selected value="1" style="color:red">Hot</option>
                            <option value="0" style="color:green">Không</option>
                        @else
                            <option value="1" style="color:red">Hot</option>
                            <option selected value="0" style="color:green">Không</option>
                        @endif
                  </select>
                </td>
                <td class="col-sm-1">
                  <select style="color:#e62e00" class="form-control movie-about" id="{{$movies->movie_id}}">
                        @if($movies->movie_about == 'phimbo')
                            <option selected value="phimbo" style="color:#e6e600">Phim bộ</option>
                            <option value="phimle" style="color:#3333cc">Phim lẻ</option>
                        @else
                            <option value="phimbo" style="color:e6e600">Phim bộ</option>
                            <option selected value="phimle" style="color:#3333cc">Phim lẻ</option>
                        @endif
                  </select>
                </td>
                <td class="col-sm-1">
                    {!! Form::select('category', $listCategory, isset($movies) ? $movies->category->category_id : '', ['class' => 'form-control category_choose','id' => $movies->movie_id]) !!}
                </td>
                <td>
                    @foreach ($movies->movie_genre as $genre)
                    <span class="badge badge-dark">{{$genre->genre_title}}</span>
                    @endforeach
                </td>
                <td class="col-sm-1">
                    {!! Form::select('country', $listCountry, isset($movies) ? $movies->country->country_id : '', ['class' => 'form-control country_choose','id' => $movies->movie_id]) !!}
                </td>
                <td>{{$movies->episode_count}} / {{$movies->sotap}}</td>
                <td>{{$movies->movie_time}}</td>
                <td>
                  <select style="color:blue" class="form-control movie-status" id="{{$movies->movie_id}}">
                        @if($movies->movie_status == 1 )
                            <option selected value="1" style="color:green">Hiển thị</option>
                            <option value="0" style="color:red">Không</option>
                        @else
                            <option value="1" style="color:green">Hiển thị</option>
                            <option selected value="0" style="color:red">Không</option>
                        @endif
                  </select>
                </td>
                <td>
                    {!! Form::selectYear('year', 2000, 2023, isset($movies->movie_year) ? $movies->movie_year : '',['class'=> 'select-year','id' => $movies->movie_id, 'placeholder' => '-- Chọn --'] ) !!}
                </td>
                <td>
                    <form method="POST">
                        {!! Form::selectRange('season', 0, 20, isset($movies->movie_season) ? $movies->movie_season : '',['class'=> 'select-season', 'id' => $movies->movie_id] ) !!}
                    </form>
                </td>
                <td>{{ $movies->created_at->format('Y-m-d') }}</td>
                <td>{{ $movies->movie_count_views }}</td>
                <td style="text-align:center">
                    {!! Form::open(['route' => ['movie.destroy', $movies->movie_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                    {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                    <a style="margin-top:5px" href="{{route('movie.edit', $movies->movie_id)}}" class="btn btn-info">Sửa</a>
                    {!! Form::close() !!}
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>

</div>
@endsection