@extends('layouts.layout')
@section('content')
<div class="row container" id="wrapper">
    <div class="halim-panel-filter">
        <div class="panel-heading">
            <div class="row">
                <div class="col-xs-6">
                    <div class="yoast_breadcrumb hidden-xs">
                        <span>
                            <span><a href="{{route('category',$getMovie->category->category_slug)}}">{{$getMovie->category->category_title}}</a> »
                                <span><a href="{{route('category',$getMovie->category->category_slug)}}">{{$getMovie->country->country_title}}</a> »
                                    @foreach($getMovie->movie_genre as $genre)
                                    <a href="{{route('genre', $genre->genre_slug)}}" rel="category tag">{{$genre->genre_title}} » </a>
                                    @endforeach
                                    <span class="breadcrumb_last" aria-current="page">{{$getMovie->movie_title}}</span>
                                </span>
                            </span>
                        </span>
                    </div>
                </div>
            </div>
        </div>
        <div id="ajax-filter" class="panel-collapse collapse" aria-expanded="true" role="menu">
            <div class="ajax"></div>
        </div>
    </div>
    <main id="main-contents" class="col-xs-12 col-sm-12 col-md-8">
        <section id="content" class="test">
            <div class="clearfix wrap-content">

                <div class="halim-movie-wrapper">
                    {{-- <div class="title-block">
                        <div id="bookmark" class="bookmark-img-animation primary_ribbon" data-id="38424">
                            <div class="halim-pulse-ring"></div>
                        </div>
                        <div class="title-wrapper" style="font-weight: bold;">
                            Bookmark
                        </div>
                    </div> --}}
                    <div class="movie_info col-xs-12">
                        <div class="movie-poster col-md-3">
                            <img class="movie-thumb" src="{{asset($getMovie->movie_image)}}" alt="{{$getMovie->movie_title}}">
                            @if ($getMovie->movie_resolution!=5)
                                @if($countEpisode > 0)
                                <div class="bwa-content">
                                    <div class="loader"></div>
                                    <a href="{{url('/xem-phim/'.$getMovie->movie_slug.'/tap-'.$getFirstEpisode->episode.'/server-'.$getMovie->server.'.html' )}}" class="bwac-btn">
                                        <i class="fa fa-play" aria-hidden="true"></i>
                                    </a>
                                </div>
                                @endif
                            @else
                            <a href="#post-trailer" style="display:block" class="btn btn-primary post-trailer">Xem trailer</a>
                            @endif
                        </div>
                        <div class="film-poster col-md-9">
                            <h1 class="movie-title title-1" style="display:block;line-height:35px;margin-bottom: -14px;color: #ffed4d;text-transform: uppercase;font-size: 18px;">{{$getMovie->movie_title}}</h1>
                            <h2 class="movie-title title-2" style="font-size: 12px;">{{$getMovie->movie_en}}</h2>
                            <ul class="list-info-group">
                                <li class="list-info-group-item"><span>Trạng Thái</span> : <span class="quality">@if ($getMovie->movie_resolution == 0)
                                        HD
                                        @elseif ($getMovie->movie_resolution == 1)
                                        SD
                                        @elseif ($getMovie->movie_resolution == 2)
                                        HDCam
                                        @elseif ($getMovie->movie_resolution == 3)
                                        Cam
                                        @elseif ($getMovie->movie_resolution == 4)
                                        FullHD
                                        @elseif ($getMovie->movie_resolution == 5)
                                        Trailer
                                        @endif</span>
                                    @if ($getMovie->movie_resolution != 5)
                                    <span class="episode">@if ($getMovie->movie_subtitle == 1)
                                        Phụ đề
                                        @else
                                        Thuyết minh
                                        @endif
                                    </span>
                                    @endif
                                </li>
                                <li class="list-info-group-item"><span>Thời lượng</span> : {{$getMovie->movie_time}}</li>
                                <li class="list-info-group-item"><span>Tập phim</span> : 
                                @if ($getMovie->movie_about == 'phimbo')
                                {{$countEpisode}}/{{$getMovie->sotap}} - @if ($countEpisode == $getMovie->sotap)
                                        Hoàn thành
                                    @else
                                        Đang cập nhật
                                    @endif
                                @else
                                    HD
                                    FULLHD
                                @endif
                                </li>
                                @if ($getMovie->movie_season != 0)
                                <li class="list-info-group-item"><span>Season</span> : {{$getMovie->movie_season}}</li>
                                @endif
                                <li class="list-info-group-item"><span>Thể loại</span> :
                                    @foreach($getMovie->movie_genre as $genre)
                                    <a href="{{route('genre', $genre->genre_slug)}}" rel="category tag">{{$genre->genre_title}},  </a>
                                    @endforeach
                                </li>
                                <li class="list-info-group-item"><span>Danh mục</span> :
                                    @foreach($getMovie->movie_category as $category)
                                    <a href="{{route('category', $category->category_slug)}}" rel="category tag">{{$category->category_title}},  </a>
                                    @endforeach
                                </li>
    
                                <li class="list-info-group-item"><span>Quốc gia</span> : <a href="" rel="tag">{{$getMovie->country->country_title}}</a></li>
                                <li class="list-info-group-item"><span>Tập mới</span> :
                                @if($countEpisode > 0)
                                    @if ($getMovie->movie_about == 'phimbo')
                                        @if(isset($getEpisode))
                                            @foreach ($getEpisode as $episode)
                                                <a href="{{url('/xem-phim/'.$episode->movie->movie_slug.'/tap-'.$episode->episode.'/server-'.$episode->server.'.html' )}}" rel="tag">Tập {{$episode->episode}}  </a>
                                            @endforeach
                                        @endif
                                    @elseif ($getMovie->movie_about == 'phimle')
                                        @foreach($getEpisode as $episode)
                                            <a href="{{url('/xem-phim/'.$episode->movie->movie_slug.'/tap-'.$episode->episode.'/server-'.$episode->server.'.html' )}}" rel="tag"> {{ $episode->episode }} </a>
                                        @endforeach
                                    @endif
                                @else
                                    Đang cập nhật
                                @endif
                                </li>
                                <li>
                                <ul class="list-inline rating" title="Average Rating">
                                    @for ($count = 1; $count <= 5; $count++)
                                        @php
                                            if ($count <= $rating){
                                                $color = 'color:#ffcc00;';
                                            } else {
                                                $color = 'color:#ccc;';
                                            }
                                        @endphp
                                        <li title="star_rating"
                                            id="{{$getMovie->movie_id}}-{{$count}}"
                                            data-index= "{{$count}}"
                                            data-movie_id="{{$getMovie->movie_id}}"
                                            data-rating="{{$rating}}"
                                            class="rating"
                                            style="cursor:pointer; {{$color}} font-size:30px;">&#9733;</li>
                                    @endfor
                                    
                                </ul>
                                </li>
                              
                                <span class="total_rating"> Đánh giá: {{$rating}}/{{$countTotal}} lượt   </span>

                            </ul>
                            @php
                                $currentUrl = Request::url();
                            @endphp
                            <div class="movie-trailer">
                              <div class="fb-like" data-href="{{ $currentUrl }}" data-width="" data-layout="" data-action="" data-size="" data-share="true"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="clearfix"></div>
                <div id="halim_trailer"></div>
                <div class="clearfix"></div>
                <div class="section-bar clearfix">
                    <h2 class="section-title"><span style="color:#ffed4d">Nội dung phim</span></h2>
                </div>
                <div class="entry-content htmlwrap clearfix">
                    <div class="video-item halim-entry-box">
                        <article id="" class="item-content">
                            Phim <a href="https://phimhay.co/goa-phu-den-38424/">{{$getMovie->movie_title}}</a> - 2021 - Mỹ:
                            <p>{!! $getMovie->movie_description !!}</p>
                        </article>
                    </div>
                </div>

                <div class="section-bar clearfix">
                    <h2 class="section-title"><span style="color:#ffed4d">Từ khóa</span></h2>
                </div>
                <div class="entry-content htmlwrap clearfix">
                    <div class="video-item halim-entry-box">
                        <article id="post-38424" class="item-content">
                            @if($getMovie->movie_tags != NULL)
                            @php
                            $tags = array();
                            $tags = explode(',', $getMovie->movie_tags);
                            @endphp
                            @foreach($tags as $key => $tag)
                            <a href="{{route('tagsMovie', $tag)}}">{{$tag}}</a>
                            @endforeach
                            @else
                            {{$getMovie->movie_title}}
                            @endif
                        </article>
                    </div>
                </div>

                <div class="section-bar clearfix">
                    <h2 class="section-title"><span style="color:#ffed4d">Bình luận</span></h2>
                </div>
                <div class="entry-content htmlwrap clearfix">
                    @php
                    $currentUrl = Request::url();
                    @endphp
                    <div class="video-item halim-entry-box">
                        <div class="fb-comments" data-href="{{$currentUrl}}" data-width="100%" data-numposts="5"></div>
                    </div>
                </div>

                @if ($getMovie->movie_trailer)
                
                <div class="section-bar clearfix" id="post-trailer">
                    <h2 class="section-title"><span style="color:#ffed4d">Trailer</span></h2>
                </div>
                <div class="entry-content htmlwrap clearfix">
                    <div class="video-item halim-entry-box">
                        <article class="item-content">
                            <iframe width="100%" height="315" src="{{ $getMovie->movie_trailer }}" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                        </article>
                    </div>
                </div>
                @endif
            </div>
        </section>
        <section class="related-movies">
            <div id="halim_related_movies-2xx" class="wrap-slider">
                <div class="section-bar clearfix">
                    <h3 class="section-title"><span>CÓ THỂ BẠN MUỐN XEM</span></h3>
                </div>
                <div id="halim_related_movies-2" class="owl-carousel owl-theme related-film">
                    @foreach ($listMovieRelate as $movie)
                    <article class="thumb grid-item post-38498">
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
                                    @endif</span><span class="episode"><i class="fa fa-play" aria-hidden="true"></i>@if ($movie->movie_subtitle == 1)
                                    Phụ đề
                                    @else
                                    Thuyết minh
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
                <script>
                    jQuery(document).ready(function($) {
                        var owl = $('#halim_related_movies-2');
                        owl.owlCarousel({
                            loop: true,
                            margin: 4,
                            autoplay: true,
                            autoplayTimeout: 4000,
                            autoplayHoverPause: true,
                            nav: true,
                            navText: ['<i class="hl-down-open rotate-left"></i>', '<i class="hl-down-open rotate-right"></i>'],
                            responsiveClass: true,
                            responsive: {
                                0: {
                                    items: 2
                                },
                                480: {
                                    items: 3
                                },
                                600: {
                                    items: 4
                                },
                                1000: {
                                    items: 4
                                }
                            }
                        })
                    });
                </script>
            </div>
        </section>
    </main>
    @include('layouts.sidebar')
</div>
@endsection