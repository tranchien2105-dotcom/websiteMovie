@extends('layouts.layout')
@section('content')
<style>
    .iframe_phim iframe {
        width: 100%;
        height: 500px;
    }
</style>

<div class="row container" id="wrapper">

    {{-- Hiển thị lỗi nếu phim không tồn tại --}}
    @if(session('error') || isset($error))
        <div class="alert alert-danger text-center" style="margin-top:20px; width:100%">
            {{ session('error') ?? $error }}
        </div>
        <script>
            // Redirect về trang chủ sau 4 giây
            setTimeout(function() {
                window.location.href = "{{ url('/') }}";
            }, 2500);
        </script>

    {{-- Nếu phim tồn tại --}}
    @elseif(isset($getMovie))
        <div class="halim-panel-filter">
            <div class="panel-heading">
                <div class="row">
                    <div class="col-xs-6">
                        <div class="yoast_breadcrumb hidden-xs">
                            <span>
                                <span><a href="">{{$getMovie->movie_title}}</a> » 
                                <span><a href="{{route('country', $getMovie->country->country_slug)}}">{{$getMovie->country->country_title}}</a> » 
                                <span class="breadcrumb_last" aria-current="page">{{$getMovie->movie_title}}</span>
                                </span>
                            </span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <main id="main-contents" class="col-xs-12 col-sm-12 col-md-8">
            <section id="content" class="test">
                <div class="clearfix wrap-content">

                    {{-- Video player --}}
                    <div class="iframe_phim">
                        {!! $getEpisode->episode_link !!}
                    </div>

                    {{-- Server & Episodes --}}
                    <div id="halim-list-server">
                        <ul class="nav nav-tabs" role="tablist">
                            @foreach($getlinkServer as $server)
                                <li role="presentation" class="{{ $loop->first ? 'active' : '' }}">
                                    <a href="#server-{{$server->linkmovie_id}}" aria-controls="server-{{$server->linkmovie_id}}" role="tab" data-toggle="tab">
                                        <i class="hl-server"></i> {{ $server->linkmovie_title }}
                                    </a>
                                </li>
                            @endforeach
                        </ul>

                        <div class="tab-content">
                            @foreach($getlinkServer as $server)
                                <div role="tabpanel" class="tab-pane {{ $loop->first ? 'active' : '' }}" id="server-{{$server->linkmovie_id}}">
                                    <div class="halim-server">
                                        <ul class="halim-list-eps">
                                            @foreach($getlisteachEpisode as $eachEpisode)
                                                @if($eachEpisode->server == $server->linkmovie_id)
                                                    <li>
                                                        <a href="{{ url('xem-phim/'.$getMovie->movie_slug.'/tap-'.$eachEpisode->episode.'/server-'.$eachEpisode->server.'.html') }}" class="halim-episode">
                                                            <span class="halim-btn halim-btn-2 {{ ($ep == $eachEpisode->episode && $activeServer == 'server-'.$server->linkmovie_id) ? 'active' : '' }}">
                                                                {{ $eachEpisode->episode }}
                                                            </span>
                                                        </a>
                                                    </li>
                                                @endif
                                            @endforeach
                                        </ul>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    </div>

                </div>
            </section>

            {{-- Related Movies --}}
            <section class="related-movies">
                <div class="section-bar clearfix">
                    <h3 class="section-title"><span>CÓ THỂ BẠN MUỐN XEM</span></h3>
                </div>
                <div class="owl-carousel owl-theme related-film">
                    @foreach($listMovieRelate as $movie)
                        <article class="thumb grid-item post-38498">
                            <div class="halim-item">
                                <a class="halim-thumb" href="{{route('movie',$movie->movie_slug)}}" title="{{$movie->movie_title}}">
                                    <figure><img class="lazy img-responsive" src="{{asset($movie->movie_image)}}" alt="{{$movie->movie_title}}" title="{{$movie->movie_title}}"></figure>
                                    <span class="status">
                                        @switch($movie->movie_resolution)
                                            @case(0) HD @break
                                            @case(1) SD @break
                                            @case(2) HDCam @break
                                            @case(3) Cam @break
                                            @case(4) FullHD @break
                                            @case(5) Trailer @break
                                        @endswitch
                                    </span>
                                    <span class="episode"><i class="fa fa-play" aria-hidden="true"></i>
                                        {{ $movie->movie_subtitle == 1 ? 'Phụ đề' : 'Thuyết minh' }}
                                    </span>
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
            </section>

        </main>

        @include('layouts.sidebar')
    @endif
</div>
@endsection
