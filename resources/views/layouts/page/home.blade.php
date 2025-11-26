@extends('layouts.layout')
@section('content')
<div class="row container" id="wrapper">
    <div class="halim-panel-filter">
        <div id="ajax-filter" class="panel-collapse collapse" aria-expanded="true" role="menu">
            <div class="ajax"></div>
        </div>
    </div>
    <div class="col-xs-12 carausel-sliderWidget">
        <section class="related-movies">
            <div id="halim_related_movies-2xx" class="wrap-slider">
                <div class="section-bar clearfix">
                    <h3 class="section-title"><span>Phim hot</span></h3>
                </div>
                <div id="halim_related_movies-2" class="owl-carousel owl-theme related-film">
                    @foreach ($getMovieHot as $movies)
                    <article class="thumb grid-item post-38498">
                        <div class="halim-item">
                            <a class="halim-thumb" href="{{route('movie',$movies->movie_slug)}}" title="{{$movies->movie_title}}">
                                <figure><img class="lazy img-responsive" src="{{$movies->movie_image}}" alt="{{$movies->movie_title}}" title="{{$movies->movie_title}}"></figure>
                                <span class="status">@if ($movies->movie_resolution == 0)
                                    HD
                                    @elseif ($movies->movie_resolution == 1)
                                    SD
                                    @elseif ($movies->movie_resolution == 2)
                                    HDCam
                                    @elseif ($movies->movie_resolution == 3)
                                    Cam
                                    @elseif ($movies->movie_resolution == 4)
                                    FullHD
                                    @elseif ($movies->movie_resolution == 5)
                                    Trailer
                                    @endif</span><span class="episode"><i class="fa fa-play" aria-hidden="true"></i>
                                    {{$movies->episode_count}} / {{$movies->sotap}} |
                                    @if ($movies->movie_subtitle == 1)
                                    Phụ đề
                                    @if ($movies->movie_season != 0)
                                    - Season {{$movies->movie_season}}
                                    @endif
                                    @else
                                    Thuyết minh
                                    @if ($movies->movie_season != 0)
                                    - Season {{$movies->movie_season}}
                                    @endif
                                    @endif</span>
                                <div class="icon_overlay"></div>
                                <div class="halim-post-title-box">
                                    <div class="halim-post-title ">
                                        <p class="entry-title">{{$movies->movie_title}}</p>
                                        <p class="original_title">{{$movies->movie_en}}</p>
                                    </div>
                                </div>
                            </a>
                        </div>
                    </article>
                    @endforeach
                </div>
            </div>
        </section>
        <div class="clearfix"></div>
    </div>
    <main id="main-contents" class="col-xs-12 col-sm-12 col-md-8" style="height: 100rem">
        @foreach ($getMovie as $category)
        <section id="halim-advanced-widget-2" >
            <div class="section-heading">
                <a href="{{route('category', $category->category_slug)}}" title="{{$category->category_title}}">
                    <span class="h-text">{{$category->category_title}}</span>
                </a>
                <a style="position:absolute; right:0;" href="{{route('category', $category->category_slug)}}" title="{{$category->category_title}}">
                    <span class="h-text">XEM THÊM</span>
                </a>
            </div>
            <div id="halim-advanced-widget-2-ajax-box" class="halim_box">
                @foreach ($category->movie->sortBy('movie_position') as $cate)
                <article class="col-md-3 col-sm-3 col-xs-6 thumb grid-item post-37606">
                    <div class="halim-item">
                        <a class="halim-thumb" href="{{route('movie',$cate->movie_slug)}}">
                            <figure><img class="lazy img-responsive" src="{{asset($cate->movie_image)}}" alt="{{$cate->movie_title}}" title="{{$cate->movie_title}}"></figure>
                            <span class="status">@if ($cate->movie_resolution == 0)
                                HD
                                @elseif ($cate->movie_resolution == 1)
                                SD
                                @elseif ($cate->movie_resolution == 2)
                                HDCam
                                @elseif ($cate->movie_resolution == 3)
                                Cam
                                @elseif ($cate->movie_resolution == 4)
                                FullHD
                                @elseif ($cate->movie_resolution == 5)
                                Trailer
                                @endif</span><span class="episode"><i class="fa fa-play" aria-hidden="true"></i>
                                <?php   
                                    $countEpisodeMovie = app\Models\Episode::where('movie_id', $cate->movie_id)->count();
                                    echo $countEpisodeMovie;
                                    ?> / {{$cate->sotap}} |
                                @if ($cate->movie_subtitle == 1)
                                Phụ đề
                                @if ($cate->movie_season != 0)
                                - Season {{$cate->movie_season}}
                                @endif
                                @else
                                Thuyết minh
                                @if ($cate->movie_season != 0)
                                - Season {{$cate->movie_season}}
                                @endif
                                @endif</span>
                            <div class="icon_overlay"></div>
                            <div class="halim-post-title-box">
                                <div class="halim-post-title ">
                                    <p class="entry-title">{{$cate->movie_title}}</p>
                                    <p class="original_title">{{$cate->movie_en}}</p>
                                </div>
                            </div>
                        </a>
                    </div>
                </article>
                @endforeach

            </div>
        </section>
        @endforeach

        <div class="clearfix"></div>

        <div class="clearfix"></div>
    </main>
    @include('layouts.sidebar')
</div>
@endsection