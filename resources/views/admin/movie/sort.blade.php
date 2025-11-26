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

                        <nav class="navbar navbar-default">
                            <div class="container-fluid">
                                <div class="navbar-header">
                                    <a class="navbar-brand" href="#">Website Phim</a>
                                </div>
                                <ul class="nav navbar-nav category_position" id="sortable_navbar">
                                    @foreach (getMenuTopSidebar('category') as $categories)
                                    <li style="margin: 0 5px" id="{{ $categories->category_id }}" class="ui-state-default"><a title="Phim Mới" href="{{route('category',$categories->category_slug)}}">{{$categories->category_title}}</a></li>
                                    @endforeach
                                </ul>

                            </div>
                        
                        </nav>

                        @foreach($getMovieCategory as $category)
                            <p style="color:blue; font-size: 16px; font-weight:bold">Danh mục: {{$category->category_title}}</p>
                            <br>
                            <div class="row movie_position sortable_movie">
                                @foreach($category->movie->sortBy('movie_position') as $movie)
                                <div class="col-lg-2 col-md-2 col-sm-12 col-xs-12 box_phim" style="height: 300px" id="{{ $movie->movie_id }}">
                                    <figure><img class="img-resonsive" height="200px" src="{{asset($movie->movie_image)}}" alt="{{$movie->movie_title}}" title="{{$movie->movie_title}}"></figure>
                                    <p class="entry-title">{{$movie->movie_title}}</p>    
                                </div>
                                @endforeach
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
