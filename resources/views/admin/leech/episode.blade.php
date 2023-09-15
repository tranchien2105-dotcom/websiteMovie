@extends('admin.app')
@section('content')
    <div class="content mt-3" style="margin:5px; overflow-x:auto;">
        <!-- Modal -->
        <table class="table mt-2" id="myTable">
            <thead>
                <tr>
                    <th>Stt</th>
                    <th>Ảnh</th>
                    <th>Tên phim</th>
                    <th>Slug phim</th>
                    <th>link_embed</th>
                    <th>link_m3u8</th>
                    <th>Số tập</th>
                    <th>Tập phim</th>
                    <th>Quản lý</th>
                    <th>Xoá tập</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($response['episodes'] as $index => $res)
                    <tr>
                        <td>{{ $index }}</td>
                        <td><img width="150px" src="{{ $response['movie']['thumb_url'] }}"></td>
                        <td>{{ $response['movie']['name'] }}</td>
                        <td>{{ $response['movie']['slug'] }}</td>
                        <td>
                            @foreach($res['server_data'] as $server1)
                                <ul style="list-style-type:none">
                                    <li>Tập {{ $server1['name']}} 
                                        <input type="text" class="form-control" value="{{ $server1['link_embed']}}"> 
                                    </li>
                                </ul>
                            @endforeach
                        </td>
                        <td>
                            @foreach($res['server_data'] as $server2)
                                <ul style="list-style-type:none">
                                    <li>Tập {{ $server2['name']}} 
                                        <input type="text" class="form-control" value="{{ $server2['link_m3u8']}}"> 
                                    </li>
                                </ul>
                            @endforeach
                        </td>
                        <td>{{ $response['movie']['episode_total'] }}</td>
                        <td>{{ $res['server_name'] }}</td>
                        <td>
                            <form action="{{ route('leechEpisodeStore', $response['movie']['slug'])}}" method="POST">
                                @csrf
                                <input type="submit" value="Thêm tập" class="btn btn-success">
                            </form>
                        </td>
                        <td>
                            <form action="" method="POST">
                                @csrf
                                <input type="submit" value="Xoá tập" class="btn btn-danger">
                            </form>
                        </td>

                    </tr>
                @endforeach
            </tbody>
        </table>



    </div>
@endsection
