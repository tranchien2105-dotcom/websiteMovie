@extends('admin.app')
@section('content')

 
    <div class="content mt-3">
        <!-- Button trigger modal -->
        <button style="margin-bottom: 15px" type="button" class="btn btn-success add-category" data-toggle="modal"
        data-target="#country">
        Thêm nhanh
    </button>
  
  <!-- Modal -->
  <div class="modal fade" id="country" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
          {!! Form::open(['route' =>'country.store', 'method'=>'POST']) !!}
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="exampleModalLongTitle">Thêm quốc gia</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body">
            <div class="form-group">
                {!! Form::label('title', 'Tiêu đề', []) !!}
                {!! Form::text('title', isset($country) ? $country->country_title : '',['class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'slug', 'onkeyup'=>'changeToSlug()']) !!}
            </div>
            <div class="form-group">
                {!! Form::label('slug', 'Slug', []) !!}
                {!! Form::text('slug', isset($country) ? $country->country_slug : '',['class'=>'form-control', 'id'=>'convert_slug']) !!}
            </div>
            <div class="form-group">
                {!! Form::label('description', 'Miêu tả', []) !!}
                {!! Form::textarea('description', isset($country) ? $country->country_description : '', ['style' => 'resize:none','class'=>'form-control', 'placeholder' =>'Nhập dữ liệu', 'id'=>'country_desctipion']) !!}
            </div>
            <div class="form-group">
                {!! Form::label('status', 'Hiển thị', []) !!}
                {!! Form::select('status', ['1' => 'Hiển thị', '0' => 'Ẩn'], isset($country) ? $country->country_status : '', ['class' => 'form-control']) !!}
            </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
          {!! Form::submit('Thêm dữ liệu',['class'=>'btn btn-success']) !!}
        </div>
      </div>
      {!! Form::close() !!}
    </div>
  </div>
        <table class="table" id="myTable">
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
                @foreach ($listCountry as $index => $countries)
                <tr>
                    <th scope="row">{{$index}}</th>
                    <td>{{$countries->country_title}}</td>
                    <td>{{$countries->country_description}}</td>
                    <td>@if ($countries->country_status == 1)
                        <span style="color:green"> Hiển thị</span>
                        @else
                        <span style="color:red"> Ẩn </span>
                        @endif
                    </td>
                    <td style="text-align:center">
                        {!! Form::open(['route' => ['country.destroy', $countries->country_id], 'method'=>'DELETE','onsubmit' =>'return confirm("Bạn có chắc muốn xóa?")']) !!}
                        {!! Form::submit('Xoá',['class'=>'btn btn-danger'],[]) !!}
                        <a href="{{route('country.edit', $countries->country_id)}}" class="btn btn-info ml-2">Sửa</a>
                        {!! Form::close() !!}
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>

    </div>

@endsection