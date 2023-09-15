@extends('admin.app')
@section('content')
    <div class="content mt-3" style="margin:5px; overflow-x:auto;">
            <!-- Modal -->
        <div class="modal fade" id="detailMovie" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
            <div class="modal-dialog" role="document">
              <div class="modal-content">
                <div class="modal-header">
                  <h5 class="modal-title" id="exampleModalLongTitle"> <span id="content-title"></span></h5>
                  <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                  </button>
                </div>
                <div class="modal-body">
                   <span id="content-detail"></span>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
                </div>
              </div>
            </div>
          </div>
        
          <div class="modal fade" id="addepisodeMovie" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
            <div class="modal-dialog" role="document">
              <div class="modal-content">
                <div class="modal-header">
                  <h5 class="modal-title" id="exampleModalLongTitle"> <span id="content-title-episode"></span></h5>
                  <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                  </button>
                </div>
                <div class="modal-body">
                   <span id="content-detail-episode"></span>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
                </div>
              </div>
            </div>
          </div>
    
    
        <table class="table mt-2" id="myTable">
            <thead>
                <tr>
                    <th>Stt</th>
                    <th>Tên phim</th>
                    <th>Tên tiếng anh</th>
                    <th>Hình ảnh </th>
                    <th>Poster </th>
                    <th>Slug </th>
                    <th>Id </th>
                    <th>Năm </th>
                    <th>Chi tiết </th>
                    <th>Tập phim</th>
                    <th>Thêm phim </th>
                    <th>Thêm tập</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($response['items'] as $index => $res)
                    <tr>
                        <th scope="row">{{ $index }}</th>
                        <td>{{ $res['name'] }}</td>
                        <td>{{ $res['origin_name'] }}</td>
                        <td><img width="150px" src="{{ $response['pathImage'] . $res['thumb_url'] }}"></td>
                        <td><img width="150px" src="{{ $response['pathImage'] . $res['poster_url'] }}"></td>
                        <td>{{ $res['slug'] }}</td>
                        <td>{{ $res['_id'] }}</td>
                        <td>{{ $res['year'] }}</td>
                        <td>
                            <button type="button" data-movie_slug="{{ $res['slug'] }}" class="btn btn-primary leenchDetail" data-toggle="modal" data-target="#detailMovie">
                                Chi tiết
                            </button>
                            {{-- <a class="btn btn-primary" href="{{ route('detailMovie', $res['slug']) }}">Chi tiết</a> --}}
                        </td>
                        <td>
                            <a href="{{ route('episodeMovie', $res['slug']) }}" class="btn btn-info">Tập phim</a>
                        </td>
                        <td>
                            @php
                                $getMovie = \App\Models\Movie::where('movie_slug', $res['slug'])->first();
                            @endphp
                            @if (!$getMovie)
                                <form action="{{ route('leechStoreMovie', $res['slug']) }}" method="POST">
                                    @csrf
                                    <input type="submit" value="Thêm phim" class="btn btn-success">
                                </form>
                            @else
                                <form action="{{ route('movie.destroy', $getMovie->movie_id) }}" method="POST">
                                    @csrf
                                    @method('DELETE')
                                    <input type="submit" class="btn btn-danger" value="Xoá phim">
                                </form>
                            @endif
                        </td>
                        <td>
                            <button type="button" data-movie_slug="{{ $res['slug'] }}" class="btn btn-danger leenchEpisodeMovie" data-toggle="modal" data-target="#addepisodeMovie">
                                Thêm tập lẻ
                            </button>
                        </td>

                    </tr>
                @endforeach
            </tbody>
        </table>



    </div>
@endsection
