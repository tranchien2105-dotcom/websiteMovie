<script type='text/javascript' src='{{asset("layout")}}/js/bootstrap.min.js?ver=5.7.2' id='bootstrap-js'></script>
<script type='text/javascript' src='{{asset("layout")}}/js/owl.carousel.min.js?ver=5.7.2' id='carousel-js'></script>
<script type='text/javascript' src='{{asset("layout")}}/js/halimtheme-core.min.js?ver=1626273138' id='halim-init-js'></script>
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