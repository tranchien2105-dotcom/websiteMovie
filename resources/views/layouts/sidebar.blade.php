<aside id="sidebar" class="col-xs-12 col-sm-12 col-md-4">
    <div id="halim_tab_popular_videos-widget-7" class="widget halim_tab_popular_videos-widget">
        <div class="section-bar clearfix">
            <div class="section-title">
                <span>Phim Hot</span>

            </div>
        </div>
        <section class="tab-content">
            <div role="tabpanel" class="tab-pane active halim-ajax-popular-post">
                <div class="halim-ajax-popular-post-loading hidden"></div>
                <div id="halim-ajax-popular-post" class="popular-post">
                    @foreach (getMenuTopSidebar('hot-sidebar') as $movie)
                    <div class="item post-37176">
                        <a href="{{route('movie',$movie->movie_slug)}}" title="{{$movie->movie_title}}">
                            <div class="item-link">
                                <img src="{{asset($movie->movie_image)}}" class="lazy post-thumb" alt="{{$movie->movie_title}}" title="{{$movie->movie_title}}" />
                                <span class="is_trailer">@if ($movie->movie_resolution == 0)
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
                                    @endif</span>
                            </div>
                            <p class="title">{{$movie->movie_title}}</p>
                        </a>
                        <div class="viewsCount" style="color: #9d9d9d;">3.2K lượt xem</div>
                        <div style="float: left;">
                            <span class="user-rate-image post-large-rate stars-large-vang" style="display: block;/* width: 100%; */">
                                <span style="width: 0%"></span>
                            </span>
                        </div>
                    </div>
                    @endforeach
                </div>
            </div>
        </section>
        <div class="clearfix"></div>
    </div>
</aside>
<aside id="sidebar" class="col-xs-12 col-sm-12 col-md-4">
    <div id="halim_tab_popular_videos-widget-7" class="widget halim_tab_popular_videos-widget">
        <div class="section-bar clearfix">
            <div class="section-title">
                <span>Phim Trailer</span>

            </div>
        </div>
        <section class="tab-content">
            <div role="tabpanel" class="tab-pane active halim-ajax-popular-post">
                <div class="halim-ajax-popular-post-loading hidden"></div>
                <div id="halim-ajax-popular-post" class="popular-post">
                    @foreach (getMenuTopSidebar('trailer-sidebar') as $movie)
                    <div class="item post-37176">
                        <a href="{{route('movie',$movie->movie_slug)}}" title="{{$movie->movie_title}}">
                            <div class="item-link">
                                <img src="{{asset($movie->movie_image)}}" class="lazy post-thumb" alt="{{$movie->movie_title}}" title="{{$movie->movie_title}}" />
                                <span class="is_trailer">@if ($movie->movie_resolution == 0)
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
                                    @endif</span>
                            </div>
                            <p class="title">{{$movie->movie_title}}</p>
                        </a>
                        <div class="viewsCount" style="color: #9d9d9d;">3.2K lượt xem</div>
                        <div style="float: left;">
                            <span class="user-rate-image post-large-rate stars-large-vang" style="display: block;/* width: 100%; */">
                                <span style="width: 0%"></span>
                            </span>
                        </div>
                    </div>
                    @endforeach
                </div>
            </div>
        </section>
        <div class="clearfix"></div>
    </div>
</aside>
<aside id="sidebar" class="col-xs-12 col-sm-12 col-md-4">
    <div id="halim_tab_popular_videos-widget-7" class="widget halim_tab_popular_videos-widget">
        <div class="section-bar clearfix">
            <div class="section-title">
                <span>Top lượt xem</span>

            </div>
        </div>
        <ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
            <li class="nav-item active">
                <a class="nav-link filter-sidebar" id="date-tab" data-toggle="pill" href="#pills-date" role="tab" aria-controls="pills-home" aria-selected="true">Ngày</a>
            </li>
            <li class="nav-item">
                <a class="nav-link filter-sidebar" id="week-tab" data-toggle="pill" href="#pills-week" role="tab" aria-controls="pills-profile" aria-selected="false">Tuần</a>
            </li>
            <li class="nav-item">
                <a class="nav-link filter-sidebar" id="month-tab" data-toggle="pill" href="#pills-month" role="tab" aria-controls="pills-contact" aria-selected="false">Tháng</a>
            </li>
        </ul>
        <div class="tab-content" id="pills-tabContent">
            <div id="halim-ajax-popular-post-default" class="popular-post">
                <span id="showMovie-4">

                </span>
            </div>
            <div class="tab-pane fade show active" id="pills-week" role="tabpanel" aria-labelledby="pills-week-tab">
                <div id="halim-ajax-popular-post" class="popular-post">
                    <span id="showMovie">

                    </span>
                </div>
            </div>
        </div>
        <div class="clearfix"></div>
    </div>
</aside>