@extends('admin.app')
@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header"> Thông tin website </div>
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
                 
                    {!! Form::open(['route' => ['info.update', $info->info_id], 'method'=>'PUT', 'enctype' => 'multipart/form-data']) !!}
                    <div class="form-group">
                        {!! Form::label('title', 'Tiêu đề', []) !!}
                        {!! Form::text('title', isset($info) ? $info->info_title : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu']) !!}
                    </div>

                    <div class="form-group">
                        {!! Form::label('description', 'Miêu tả', []) !!}
                        {!! Form::textarea('description', isset($info) ? $info->info_description : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'info_desctipion']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('copyright', 'Bản quyền', []) !!}
                        {!! Form::text('copyright', isset($info) ? $info->info_copyright : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu']) !!}
                    </div>
                    <div class="form-group">
                        {!! Form::label('email', 'Email liên hệ', []) !!}
                        {!! Form::text('email', isset($info) ? $info->info_email : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu']) !!}
                    </div>

                    <div class="form-group">
                        {!! Form::label('image', 'Hình ảnh', []) !!}
                        {!! Form::file('image',['class' => 'form-control-file'] ) !!}
                        @if(isset($info))
                        <img width="20%" src="{{asset($info->info_logo)}}" alt="Chưa hiển thị hình ảnh">
                        @endif
                    </div>
                
                    <div class="text-center">
                        {!! Form::submit('Cập nhật',['class'=>'btn btn-success']) !!}
                    </div>
                   
                    {!! Form::close() !!}
                </div>
            </div>
        </div>
    </div>
   
</div>
@endsection