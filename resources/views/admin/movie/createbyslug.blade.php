@extends('admin.app')
@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-12">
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
                   
                    <div>
                        <form action="{{route('createMovieBySlug')}}" method="POST">
                            @csrf
                            <div style="display: flex">
                                <input required name="slug" type="text" placeholder="Điền slug" class="form-control">
                                <input type="submit" class="btn btn-success" style="margin-left: 5px ">
                            </div>
                           
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>
@endsection