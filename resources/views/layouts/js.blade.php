<script type='text/javascript' src='{{asset("layout")}}/js/bootstrap.min.js?ver=5.7.2' id='bootstrap-js'></script>
<script type='text/javascript' src='{{asset("layout")}}/js/owl.carousel.min.js?ver=5.7.2' id='carousel-js'></script>
<script type='text/javascript' src='{{asset("layout")}}/js/halimtheme-core.min.js?ver=1626273138' id='halim-init-js'></script>
<div id="fb-root"></div>
<script async defer crossorigin="anonymous" src="https://connect.facebook.net/en_US/sdk.js#xfbml=1&version=v15.0&appId=1224905547977530&autoLogAppEvents=1" nonce="ysZoTM80"></script>
<script>
    jQuery(document).ready(function($) {
        var owl = $('#halim_related_movies-2');
        owl.owlCarousel({
            loop: true,
            margin: 5,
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
                    items: 5
                },
                1000: {
                    items: 6
                }
            }
        })
    });
</script>
<script>
    $(window).on('load',function(){
        $('#bannerButton').modal('show');
    });
</script>
<script>
    function removeBackground(movie_id){
        for(var count = 1; count <=5; count ++){
            $('#' + movie_id + '-' + count).css('color','#ccc');
        }
    }
    $(document).on('mouseenter','.rating',function(){
        var index = $(this).data("index");
        var movie_id = $(this).data('movie_id');
        removeBackground(movie_id);
        for (var count = 1; count <= index; count ++ ){
            $('#' + movie_id + '-' + count).css('color', '#ffcc00');
        }
    })
    $(document).on("mouseleave",'.rating',function(){
        var index = $(this).data("index");
        var movie_id = $(this).data('movie_id');
        var rating = $(this).data("rating");
        removeBackground(movie_id);
        for (var count = 1; count <= rating; count ++ ){
            $('#' + movie_id + '-' + count).css('color', '#ffcc00');
        }
    })
    $(document).on('click','.rating',function(){
        var index = $(this).data("index");
        var movie_id = $(this).data('movie_id');
        $.ajax({
            url: "{{route('addRating')}}",
            method: "POST",
            data: {
                index:index,
                movie_id: movie_id
            },
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            },
            success: function(data) {
                if(data == 'done'){
                    alert('Bạn đã đánh giá ' + index + " trên 5");
                    location.reload();
                } else if(data == 'exist'){
                    alert('Bạn đã đánh giá phim này rồi, cảm ơn bạn nhé');
                    location.reload();
                } else {
                    alert("Lỗi đánh giá")
                }
            }
        })  
    })
    

</script>
<script>
    $(document).ready(function() {
        $.ajax({
            url: "{{route('filterMovie')}}",
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            },
            method: "POST",
            success: function(data) {
                $('#showMovie-4').html(data);
            }
        })
    })
    $('.filter-sidebar').click(function() {
        let href = $(this).attr('href');
        if (href == '#pills-date') {
            var position = 0;
        } else if (href == '#pills-week') {
            var position = 1;
        } else if (href == '#pills-month') {
            var position = 2;
        }
        $.ajax({
            url: "{{route('filterMovie')}}",
            method: "POST",
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            },
            data: {
                position: position,
            },
            success: function(data) {
                $('#halim-ajax-popular-post-default').css('display', 'none');
                $('#showMovie').html(data);
            }
        });

    })
</script>
<script>
    $('.post-trailer').click(function() {
        var id = $(this).attr('href');
        $('html,body').animate({
            scrollTop: $(id).offset().top
        }, 'slow');
    })
</script>
<script>
    $(document).ready(function() {
        $('#search').keyup(function() {
            $('#result').html('');
            var search = $('#search').val();
            if (search != '') {
                $('#result').css('display', 'inherit');
                var expression = new RegExp(search, "i");
                $.getJSON("/json/movie.json", function(data) {
                    $.each(data, function(key, value) {
                        if (value.movie_title.search(expression) != -1 || value.movie_description.search(expression) != -1) {
                            $('#result').append('<li style="cursor:pointer; display: flex; max-height: 200px;" class="list-group-item link-class"><img src="/' + value.movie_image + '" style="width:100px; height:150px"  /><div style="flex-direction: column; margin-left: 2px;"><h4 width="100%">' + value.movie_title + '</h4><span style="display: -webkit-box; max-height: 8.2rem; -webkit-box-orient: vertical; overflow: hidden; text-overflow: ellipsis; white-space: normal; -webkit-line-clamp: 5; line-height: 1.6rem;" class="text-muted">| ' + value.movie_description + '</span></div></li>');
                        }
                    });
                })
            } else {
                $('#result').css('display', 'none');
            }
        })
        $('#result').on('click', 'li', function() {
            var text = $(this).text().split('|');
            $('#search').val($.trim(text[0]));
            $('#result').html('');
            $('#result').css('display', 'none');
        });
    })
</script>