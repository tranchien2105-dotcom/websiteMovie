<style>
    #header .site-title {
        background: url("{{ asset("$getInfor->info_logo")}}") no-repeat top left;
        background-size: contain;
        text-indent: -9999px;
        margin-top: 10px;
        height: 62px;
    }
</style>
 <header id="header">
      <div class="container">
          <div class="row" id="headwrap">
              <div class="col-md-3 col-sm-6 slogan">
                  <p class="site-title"><a class="logo" href="/" title="phim hay ">Phim Hay</p>
                  </a>
              </div>
              <div class="col-md-5 col-sm-6 halim-search-form hidden-xs">
                  <div class="header-nav">
                      <div class="col-xs-12">
                          <form id="search-form-pc" name="halimForm" role="search" action="{{route('searchMovie')}}" method="GET">
                              <div class="form-group">
                                  <div class="input-group col-xs-12">
                                      <div>
                                          <input id="search" type="text" name="keyMovie" class="form-control" placeholder="Tìm kiếm..." autocomplete="off" required>
                                          <i class="animate-spin hl-spin4 hidden"></i>
                                      </div> 
                                  </div>
                              </div>
                          </form>
                          <ul id="result" class="ui-autocomplete ajax-results"></ul>
                      </div>
                  </div>
              </div>
              <div class="col-md-4 hidden-xs">
                  <div id="get-bookmark" class="box-shadow"><i class="fa fa-film"></i><span> Web Phim</span><span class="count">0</span></div>
                  <div id="bookmark-list" class="hidden bookmark-list-on-pc">
                      <ul style="margin: 0;"></ul>
                  </div>
              </div>
          </div>
      </div>
  </header>