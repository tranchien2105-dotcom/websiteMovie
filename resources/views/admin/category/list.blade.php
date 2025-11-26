@extends('admin.app')
@section('content')
    <div class="container">
        <div class="mt-3">

            <button style="margin-bottom: 15px" type="button" class="btn btn-success add-category" data-toggle="modal"
                data-target="#category">
                Thêm nhanh
            </button>

            <div class="modal fade" id="category" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle"
                aria-hidden="true">
                <div class="modal-dialog modal-dialog-centered" role="document">
                    {!! Form::open(['route' => 'category.store', 'method' => 'POST']) !!}
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLongTitle">Thêm danh mục</h5>
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                        </div>
                        <div class="modal-body">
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
                    
                                    <div class="form-group">
                                        {!! Form::label('title', 'Tiêu đề', []) !!}
                                        {!! Form::text('title', isset($category) ? $category->category_title : '', [
                                            'class' => 'form-control',
                                            'placeholder' => 'Nhập dữ liệu',
                                            'id' => 'slug',
                                            'onkeyup' => 'changeToSlug()',
                                        ]) !!}
                                    </div>
                                    <div class="form-group">
                                        {!! Form::label('slug', 'Slug', []) !!}
                                        {!! Form::text('slug', isset($category) ? $category->category_slug : '', [
                                            'class' => 'form-control',
                                            'id' => 'convert_slug',
                                        ]) !!}
                                    </div>
                                    <div class="form-group">
                                        {!! Form::label('description', 'Miêu tả', []) !!}
                                        {!! Form::textarea('description', isset($category) ? $category->category_description : '', [
                                            'style' => 'resize:none',
                                            'class' => 'form-control',
                                            'placeholder' => 'Nhập dữ liệu',
                                            'id' => 'category_desctipion',
                                        ]) !!}
                                    </div>
                                    <div class="form-group">
                                        {!! Form::label('status', 'Hiển thị', []) !!}
                                        {!! Form::select(
                                            'status',
                                            ['1' => 'Hiển thị', '0' => 'Ẩn'],
                                            isset($category) ? $category->category_status : '',
                                            ['class' => 'form-control'],
                                        ) !!}
                                    </div>

                                    
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
                            {!! Form::submit('Thêm dữ liệu', ['class' => 'btn btn-success']) !!}
                        </div>
                    </div>
                    {!! Form::close() !!}
                </div>
            </div>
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
                <tbody id="sort-table-category">
                    @foreach ($listCategory as $index => $categories)
                        <tr id="{{ $categories->category_id }}">
                            <th scope="row">{{ $index }}</th>
                            <td>{{ $categories->category_title }}</td>
                            <td>{{ $categories->category_description }}</td>
                            <td>
                                @if ($categories->category_status == 1)
                                    <span style="color:green"> Hiển thị</span>
                                @else
                                    <span style="color:red"> Ẩn </span>
                                @endif
                            </td>
                            <td style="text-align:center">
                                {!! Form::open([
                                    'route' => ['category.destroy', $categories->category_id],
                                    'method' => 'DELETE',
                                    'onsubmit' => 'return confirm("Bạn có chắc muốn xóa?")',
                                ]) !!}
                                {!! Form::submit('Xoá', ['class' => 'btn btn-danger'], []) !!}
                                <a href="{{ route('category.edit', $categories->category_id) }}"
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
