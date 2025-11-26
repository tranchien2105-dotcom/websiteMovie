@extends('layouts.layout')
@section('content')
<div class="row container" id="wrapper">
    <div class="halim-panel-filter">
        <div class="panel-heading">
            <div class="row">
                <div class="col-xs-6">
                    <div class="yoast_breadcrumb hidden-xs"><span><span><a href="">{{$getCategory->category_title}}</a> » <span class="breadcrumb_last" aria-current="page">2022</span></span></span></div>
                </div>
            </div>
        </div>
        <div id="ajax-filter" class="panel-collapse collapse" aria-expanded="true" role="menu">
            <div class="ajax"></div>
        </div>
    </div>
    <main id="main-contents" class="col-xs-12 col-sm-12 col-md-8" style="height: 80rem">
        <section>
            <div class="section-bar clearfix">
                <h1 class="section-title"><span>{{$getCategory->category_title}}</span></h1>
            </div>
            <div class="section-bar clearfix">
                <div class="row">
                    @include('layouts.filter')
                </div>
            </div>
            <div class="halim_box">
                @foreach ($getMovie as $movie)
                <article class="col-md-3 col-sm-3 col-xs-6 thumb grid-item post-27021">
                    <div class="halim-item">
                        <a class="halim-thumb" href="{{route('movie',$movie->movie_slug)}}" title="{{$movie->movie_title}}">
                            <figure><img class="lazy img-responsive" src="{{asset($movie->movie_image)}}" alt="{{$movie->movie_title}}" title="{{$movie->movie_title}}"></figure>
                            <span class="status">@if ($movie->movie_resolution == 0)
                                HD
                                @elseif ($movie->movie_resolution == 1)
                                SD
                                @elseif ($movie->movie_resolution == 2)
                                HDCam
                                @elseif ($movie->movie_resolution == 3)
                                Cam
                                @elseif ($movie->movie_resolution == 4)
                                FullHD
                                @elseif ($movie->movie_resolution == 5)
                                Trailer
                                @endif</span><span class="episode"><i class="fa fa-play" aria-hidden="true"></i>
                                {{$movie->episode_count}} / {{$movie->sotap}} |
                                @if ($movie->movie_subtitle == 1)
                                Phụ đề
                                @if ($movie->movie_season != 0)
                                - Season {{$movie->movie_season}}
                                @endif
                                @else
                                Thuyết minh
                                @if ($movie->movie_season != 0)
                                - Season {{$movie->movie_season}}
                                @endif
                                @endif</span>
                            <div class="icon_overlay"></div>
                            <div class="halim-post-title-box">
                                <div class="halim-post-title ">
                                    <p class="entry-title">{{$movie->movie_title}}</p>
                                    <p class="original_title">{{$movie->movie_en}}</p>
                                </div>
                            </div>
                        </a>
                    </div>
                </article>
                @endforeach
            </div>
            <div class="clearfix"></div>
            <div class="text-center">
                {!! $getMovie->links("pagination::bootstrap-4") !!}
            </div>
        </section>
    </main>
    
    @include('layouts.sidebar')
    
    
</div>
@endsection