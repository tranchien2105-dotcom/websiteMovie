@extends('admin.app')
@section('content')
    <div class="container">
        <div class="mt-3">
            <table class="table mt-2" id="myTable">
                <thead>
                    <tr>
                        <th>Stt</th>
                        <th>Tiêu đề</th>
                        <th>Nội dung</th>
                        <th>Trạng thái</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($listLink as $index => $link)
                        <tr>
                            <th scope="row">{{ $index }}</th>
                            <td>{{ $link->linkmovie_title }}</td>
                            <td>{{ $link->linkmovie_description }}</td>
                            <td>
                                @if ($link->linkmovie_status == 1)
                                    <span style="color:green"> Hiển thị</span>
                                @else
                                    <span style="color:red"> Ẩn </span>
                                @endif
                            </td>
                            <td style="text-align:center">
                                {!! Form::open([
                                    'route' => ['linkmovie.destroy', $link->linkmovie_id],
                                    'method' => 'DELETE',
                                    'onsubmit' => 'return confirm("Bạn có chắc muốn xóa?")',
                                ]) !!}
                                {!! Form::submit('Xoá', ['class' => 'btn btn-danger'], []) !!}
                                <a href="{{ route('linkmovie.edit', $link->linkmovie_id) }}"
                                    class="btn btn-info">Sửa</a>
                                {!! Form::close() !!}
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>

        </div>
    </div>
@endsection
