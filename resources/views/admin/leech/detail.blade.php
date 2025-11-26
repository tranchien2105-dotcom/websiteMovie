@extends('admin.app')
@section('content')
    <div class="content mt-3" style="margin:5px; overflow-x:auto;">
        <!-- Modal -->
        <table class="table mt-2" id="myTable">
            <thead>
                <tr>
                    <th>tên</th>
                    <th>tiếng anh</th>
                    {{-- <th>content </th> --}}
                    <th>type </th>
                    <th>thumb_url </th>
                    <th>poster_url </th>
                    <th>is_copyright </th>
                    <th>trailer_url </th>
                    <th>time</th>
                    <th>tập hiện tại </th>
                    <th>tổng tập </th>
                    <th>quality </th>
                    <th>lang </th>
                    <th>notify</th>
                    <th>showtimes </th>
                    <th>year </th>
                    <th>view</th>
                    <th>actor </th>
                    <th>director</th>
                    <th>category</th>
                    <th>country</th>
                    <th>chieurap </th>
                    <th>sub_docquyen</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($movies as $movie)
                    <tr>
                        <td>{{ $movie['name'] }}</td>
                        <td>{{ $movie['origin_name'] }}</td>
                        {{-- <td>{{ $movie['content'] }}</td> --}}
                        <td>{{ $movie['type'] }}</td>
                        <td><img width="150px" src="{{ $movie['thumb_url'] }}"></td>
                        <td><img width="150px" src="{{ $movie['poster_url'] }}"></td>
                        <td>{{ $movie['is_copyright'] }}</td>
                        <td><a target="_blank" href="{{ $movie['trailer_url'] }}">{{ $movie['trailer_url'] }}</a></td>
                        <td>{{ $movie['time'] }}</td>
                        <td>{{ $movie['episode_current'] }}</td>
                        <td>{{ $movie['episode_total'] }}</td>
                        <td>{{ $movie['quality'] }}</td>
                        <td>{{ $movie['lang'] }}</td>
                        <td>{{ $movie['notify'] }}</td>
                        <td>{{ $movie['showtimes'] }}</td>
                        <td>{{ $movie['year'] }}</td>
                        <td>{{ $movie['view'] }}</td>
                        <td>
                            @foreach ($movie['actor'] as $actor)
                                <span class="badge badge-info">{{ $actor }}</span>
                            @endforeach
                        </td>
                        <td>
                            @foreach ($movie['director'] as $director)
                                <span class="badge badge-info">{{ $director }}</span>
                            @endforeach
                        </td>
                        <td>
                            @foreach ($movie['category'] as $category)
                                <span class="badge badge-info">{{ $category['name'] }}</span>
                            @endforeach
                        </td>

                        <td>
                            @foreach ($movie['country'] as $country)
                                <span class="badge badge-info">{{ $country['name'] }}</span>
                            @endforeach
                        </td>
                        <td>
                            @if ($movie['chieurap'] == true)
                                <span class="text text-success">True</span>
                            @else
                                <span class="text text-danger">False</span>
                            @endif
                        </td>
                        <td>
                            @if ($movie['sub_docquyen'] == true)
                                <span class="text text-success">True</span>
                            @else
                                <span class="text text-danger">False</span>
                            @endif
                        </td>



                    </tr>
                @endforeach
            </tbody>
        </table>



    </div>
@endsection
