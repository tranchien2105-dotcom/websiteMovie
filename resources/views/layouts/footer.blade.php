<footer id="footer" class="clearfix">
        <div class="container footer-columns">
            <div class="row container">
                <div class="widget about col-xs-12 col-sm-4 col-md-4">
                    <div class="footer-logo">
                        <img class="img-responsive" src="{{ asset("$getInfor->info_logo")}}" alt="Phim hay 2021- Xem phim hay nhất" />
                    </div>
                    Liên hệ QC: <a href="/cdn-cgi/l/email-protection" class="__cf_email__" data-cfemail="e5958d8c888d849ccb868aa58288848c89cb868a88">{{ $getInfor->info_email }}</a>
                </div>
                <div class="widget about col-xs-12 col-sm-4 col-md-6">
                    <div class="footer-logo">
                        <p>{{ $getInfor->info_description }}</p>  
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <div class="col-xs-12 col-sm-4 col-md-12">
        <p style="text-align: center;margin-top: 5px">{{ $getInfor->info_copyright }}</p>  
    </div>