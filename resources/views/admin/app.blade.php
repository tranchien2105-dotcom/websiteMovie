<!--
   Auth  : W3layouts
   Author URL: http://w3layouts.com
   License: Creative Commons Attribution 3.0 Unported
   Lice  e URL: http://creativecommons.org/licenses/by/3.0/
   -->
<!DOCTYPE html>
<htm>

    <head>
        <title>
            Admin
        </title>
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <meta name="keywords"
            content="Glance Design Dashboard Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
      SmartPhone Compatible web template, free WebDesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
        <meta name="csrf-token" content="{{ csrf_token() }}">
        <script type="application/x-javascript">
      addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false);
      
                          function hideURLbar() { window.scrollTo(0, 1); }
   </script>
        <!-- Bootstrap Core CSS -->
        <link href="{{ asset('backend/css/bootstrap.css') }}" rel="stylesheet" type="text/css" />
        <link rel="stylesheet" href="//code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
        <!-- Custom CSS -->
        <link href="{{ asset('backend/css/style.css') }}" rel="stylesheet" type="text/css" />
        <link href="{{ asset('backend/css/font-awesome.css') }}" rel="stylesheet" />
        <meta name="csrf-token" content="{{ csrf_token() }}">


        <link href="{{ asset('backend/css/SidebarNav.min.css') }}" media="all" rel="stylesheet" type="text/css">

        <script src="{{ asset('backend/js/jquery-1.11.1.min.js') }}"></script>

        <script src="{{ asset('backend/js/modernizr.custom.js') }}"></script>
        <!--webfonts-->
        <link
            href="//fonts.googleapis.com/css?family=PT+Sans:400,400i,700,700i&amp;subset=cyrillic,cyrillic-ext,latin-ext"
            rel="stylesheet" />
        <!--//webfonts-->
        <!-- chart -->
        <script src="{{ asset('backend/js/Chart.js') }}"></script>
        <!-- //chart -->
        <!-- Metis Menu -->
        <script src="{{ asset('backend/js/metisMenu.min.js') }}"></script>
        <script src="{{ asset('backend/js/custom.js') }}"></script>
        <link href="{{ asset('backend/css/custom.css') }}" rel="stylesheet" />
        
        <!--//Metis Menu -->
        <style>
            #chartdiv {
                width: 100%;
                height: 295px;
            }
        </style>
        <link href="//cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css" rel="stylesheet" />
        <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.js"></script>
        <script>
            $( function() {
              $( "#sortable_navbar" ).sortable({
                placeholder: "ui-state-highlight",
                update: function(event, ui) {
                    var arrayId = [];
                    $('.category_position li').each(function(){
                        arrayId.push($(this).attr('id'));
                    })
                    $.ajax({
                        url:"{{ route('resortingCategory') }}",
                        method:"POST",
                        headers: {
                            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                        },
                        data:{arrayId:arrayId},
                      
                        success: function(data) {
                            alert('Sắp xếp thứ tự thành công');
                            location.reload();
                        }
                    })
                }
              });
              $( "#sortable_navbar" ).disableSelection();
            } );
            </script>
            <script>
                $( function() {
                    $(".sortable_movie" ).sortable({
                        placeholder: "ui-state-highlight",
                        update: function(event, ui) {
                            var arrayMovie = [];
                            $('.movie_position .box_phim').each(function(){
                                arrayMovie.push($(this).attr('id'));
                            })
                            $.ajax({
                                url:"{{ route('resortingMovie') }}",
                                method:"POST",
                                headers: {
                                    'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                                },
                                data:{arrayMovie:arrayMovie},
                            
                                success: function(data) {
                                    alert('Sắp xếp thứ tự thành công');
                                    location.reload();
                                }
                            })
                        }
                    });
                    $("#sortable_movie" ).disableSelection();
                });
                
            </script>

        <!--pie-chart -->
        <!-- index page sales reviews visitors pie chart -->
        <script src="{{ asset('backend/s/pie-chart.js') }}" type="text/javascript"></script>
        <script type="text/javascript">
            $(document).ready(function() {
                        $('#
                            demo - pie - 1 ').pieChart({
                            barColor: '#2dde98',
                            trackColor: '#eee',
                            lineCap: 'round',
                            lineWidth: 8,
                            onStep: function(from, to, percent) {
                                $(this.element)
                                    .find('.pie-value')
                                    .text(Math.round(percent) + '%');
                            },
                        });

                    $('#demo-pie-2').pieChart({
                        barColor: '#8e43e7',
                        trackColor: '#eee',
                        lineCap: 'butt',
                        lineWidth: 8,
                        onStep: function(from, to, percent) {
                            $(this.element)
                                .find('.pie-value')
                                .text(Math.round(percent) + '%');
                        },
                    });

                    $('#demo-pie-3').pieChart({
                        barColor: '#ffc168',
                        trackColor: '#eee',
                        lineCap: 'square',
                        lineWidth: 8,
                        onStep: function(from, to, percent) {
                            $(this.element)
                                .find('.pie-value')
                                .text(Math.round(percent) + '%');
                        },
                    }); <
                    script >
                    <
                    link href = "{{ asset('backend/css/owl.carousel.css') }}"
                    rel = "stylesheet" / >
                    <
                    script src = "{{ asset('backend/js/owl.carousel.js') }}" >
        </script>
        <script>
            $(document).ready(function() {
                $('#owl-demo').owlCarousel({
                    items: 3,
                    lazyLoad: true,
                    autoPlay: true,
                    pagination: true,
                    nav: true,
                });
            });
        </script>
    </head>

    <body class="cbp-spmenu-push">
        @if (Auth::check())
            <div class="main-content">
                <div class="cbp-spmenu cbp-spmenu-vertical cbp-spmenu-left" id="cbp-spmenu-s1">

                    <aside class="sidebar-left">
                        <nav class="navbar navbar-inverse">
                            <div class="navbar-header">
                                <button type="button" class="navbar-toggle collapsed" data-toggle="collapse"
                                    data-target=".collapse" aria-expanded="false">
                                    <span class="sr-only">Toggle navigation</span>
                                    <span class="icon-bar"></span>
                                    <span class="icon-bar"></span>
                                    <span class="icon-bar"></span>
                                </button>
                                <h1>
                                    <a class="navbar-brand" href="{{ route('layout') }}"><span class="fa fa-area-chart"></span>
                                        Glance<span class="dashboard_text">Trang chủ</span></a>
                                </h1>
                            </div>
                            <div class="collapse navbar-collapse" id="bs-example-navbar-collapse-1">
                                <ul class="sidebar-menu">
                                    <li class="header">Quản lý</li>
                                    @php
                                        $segment = Request::segment(1);
                                    @endphp
                                    <li class="treeview {{ $segment == 'home' ? 'active' : '' }}">
                                        <a href="{{ route('info.create') }}">
                                            <i class="fa fa-dashboard"></i> <span>Thông tin</span>
                                        </a>
                                    </li>
                                    <li class="treeview {{ $segment == 'category' ? 'active' : '' }}">
                                        <a href="">
                                            <i class="fa fa-laptop"></i>
                                            <span>Danh mục phim</span>
                                            <i class="fa fa-angle-left pull-right"></i>
                                        </a>
                                        <ul class="treeview-menu">
                                            <li>
                                                <a href="{{ route('category.create') }}"><i
                                                        class="fa fa-angle-right"></i> Thêm danh mục</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('category.index') }}"><i
                                                        class="fa fa-angle-right"></i> Liệt kê</a>
                                            </li>
                                        </ul>
                                    </li>
                                    <li class="treeview {{ $segment == 'genre' ? 'active' : '' }}">
                                        <a href="">
                                            <i class="fa fa-github-alt"></i>
                                            <span>Thể loại</span>
                                            <i class="fa fa-angle-left pull-right"></i>
                                        </a>
                                        <ul class="treeview-menu">
                                            <li>
                                                <a href="{{ route('genre.create') }}"><i class="fa fa-angle-right"></i>
                                                    Thêm thể loại</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('genre.index') }}"><i class="fa fa-angle-right"></i>
                                                    Liệt kê</a>
                                            </li>
                                        </ul>
                                    </li>
                                    <li class="treeview {{ $segment == 'country' ? 'active' : '' }}">
                                        <a href="">
                                            <i class="fa fa-flag"></i>
                                            <span>Quốc gia</span>
                                            <i class="fa fa-angle-left pull-right"></i>
                                        </a>
                                        <ul class="treeview-menu">
                                            <li>
                                                <a href="{{ route('country.create') }}"><i
                                                        class="fa fa-angle-right"></i> Thêm quốc gia</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('country.index') }}"><i
                                                        class="fa fa-angle-right"></i> Liệt kê</a>
                                            </li>
                                        </ul>
                                    </li>
                                    <li class="treeview {{ $segment == 'movie' ? 'active' : '' }}">
                                        <a href="">
                                            <i class="fa fa-film"></i>
                                            <span>Phim</span>
                                            <i class="fa fa-angle-left pull-right"></i>
                                        </a>
                                        <ul class="treeview-menu">
                                            <li>
                                                <a href="">
                                                    <span>Thêm phim</span>
                                                    <i class="fa fa-angle-left pull-right"></i>
                                                </a>
                                                <ul class="treeview-menu">
                                                    <li> <a href="{{ route('movie.create') }}"></i>
                                                    Thêm phim</a></li>
                                                    <li> <a href="{{ route('addBySlug') }}"></i>
                                                    Thêm phim bằng slug </a></li>
                                                </ul>
                                               
                                            </li>
                                            <li>
                                                <a href="{{ route('movie.index') }}"></i>
                                                    Liệt kê</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('sortMovie') }}"></i>
                                                    Sắp xếp</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('leechMovie') }}">
                                                    Leech</a>
                                            </li>
                                        </ul>
                                    </li>
                                    <li class="treeview {{ $segment == 'linkmovie' ? 'active' : '' }}">
                                        <a href="">
                                            <i class="fa fa-link"></i>
                                            <span>Link phim</span>
                                            <i class="fa fa-angle-left pull-right"></i>
                                        </a>
                                        <ul class="treeview-menu">
                                            <li>
                                                <a href="{{ route('linkmovie.create') }}"><i class="fa fa-angle-right"></i>
                                                    Thêm link phim</a>
                                            </li>
                                            <li>
                                                <a href="{{ route('linkmovie.index') }}"><i class="fa fa-angle-right"></i>
                                                    Liệt kê</a>
                                            </li>
                                        </ul>
                                    </li>
                        
                            </div>
                        </nav>
                    </aside>
                </div>
            @else
                @yield('content_login')
        @endif

        <!--left-fixed -navigation-->
        <!-- header-starts -->
        <div class="sticky-header header-section">
            <div class="header-left">
                <!--toggle button start-->
                <button id="showLeftPush"><i class="fa fa-bars"></i></button>
                <!--toggle button end-->
                <div class="profile_details_left">
                    <!--notifications of menu start -->
                    <ul class="nofitications-dropdown">
                        <li class="dropdown head-dpdn">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i
                                    class="fa fa-tasks"></i><span class="badge blue1">8</span></a>
                        </li>
                    </ul>
                    <div class="clearfix"></div>
                </div>
                <!--notification menu end -->
                <div class="clearfix"></div>
            </div>
            <div class="header-right">
                <!--search-box-->
                <div class="search-box">
                    <form class="input">
                        <input class="sb-search-input input__field--madoka" placeholder="Search..." type="search"
                            id="input-31" />
                        <label class="input__label" for="input-31">
                            <svg class="graphic" width="100%" height="100%" viewBox="0 0 404 77"
                                preserveAspectRatio="none">
                                <path d="m0,0l404,0l0,77l-404,0l0,-77z" />
                            </svg>
                        </label>
                    </form>
                </div>
                <!--//end-search-box-->
                <div class="profile_details">
                    <ul>
                        <li class="dropdown profile_details_drop">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown" aria-expanded="false">
                                <div class="profile_img">
                                    <span class="prfil-img"><img src="{{ asset('backend/images/2.jpg') }}"
                                            alt="" />
                                    </span>
                                    <div class="user-name">
                                        <p>{{ Auth::user()->name }}</p>
                                        <span>Quản lý</span>
                                    </div>
                                    <i class="fa fa-angle-down lnr"></i>
                                    <i class="fa fa-angle-up lnr"></i>
                                    <div class="clearfix"></div>
                                </div>
                            </a>
                            <ul class="dropdown-menu drp-mnu">
                                <li>
                                    <a href="#"><i class="fa fa-cog"></i> Settings</a>
                                </li>
                                <li>
                                    <a href="#"><i class="fa fa-user"></i> My Account</a>
                                </li>
                                <li>
                                    <a href="#"><i class="fa fa-suitcase"></i> Profile</a>
                                </li>
                                <li>
                                    <form action="{{ route('logout') }}" method="POST">
                                        @csrf
                                        <input type="submit" class="btn btn-danger btn-sm" value="logout">

                                    </form>
                                </li>
                            </ul>
                        </li>
                    </ul>
                </div>
                <div class="clearfix"></div>
            </div>
            <div class="clearfix"></div>
        </div>
        <div id="page-wrapper">
            <div class="main-page">
                <div class="col_3">
                    <div class="col-md-3 widget widget1">
                        <div class="r3_counter_box">
                            <i class="pull-left fa fa-dollar icon-rounded"></i>
                            <a href="{{ route('category.index') }}">
                                <div class="stats">
                                    <h5><strong>{{ $countCategory }}</strong></h5>
                                    <span>Danh mục</span>
                                </div>
                            </a>
                        </div>
                    </div>
                    <div class="col-md-3 widget widget1">
                        <div class="r3_counter_box">
                            <i class="pull-left fa fa-laptop user1 icon-rounded"></i>
                            <a href="{{ route('genre.index') }}">
                                <div class="stats">
                                    <h5><strong>{{ $countGenre }}</strong></h5>
                                    <span>Thể loại</span>
                                </div>
                            </a>

                        </div>
                    </div>
                    <div class="col-md-3 widget widget1">
                        <div class="r3_counter_box">
                            <i class="pull-left fa fa-globe user2 icon-rounded"></i>
                            <a href="{{ route('country.index') }}">
                                <div class="stats">
                                    <h5><strong>{{ $countCountry }}</strong></h5>
                                    <span>Quốc gia</span>
                                </div>
                            </a>

                        </div>
                    </div>
                    <div class="col-md-3 widget widget1">
                        <div class="r3_counter_box">
                            <i class="pull-left fa fa-film dollar1 icon-rounded"></i>
                            <a href="{{ route('movie.index') }}">
                                <div class="stats">
                                    <h5><strong>{{ $countMovie }}</strong></h5>
                                    <span>Phim</span>
                                </div>
                            </a>

                        </div>
                    </div>
                    <div class="col-md-3 widget">
                        <div class="r3_counter_box">
                            <i class="pull-left fa fa-users dollar2 icon-rounded"></i>
                            <div class="stats">
                                <h5><strong>Đang cập nhật...</strong></h5>
                                <span>Tổng User</span>
                            </div>
                        </div>
                    </div>
                    <div class="clearfix"></div>
                </div>


                <div class="form-grids row form-grids-right">
                    <div class="widget-shadow" data-example-id="basic-forms">
                        <div class="form-title">
                            <h4>Bảng dữ liệu:</h4>
                        </div>
                        <div class="form-body">

                            @yield('content')

                        </div>
                    </div>
                </div>
            </div>
        </div>


        <!--footer-->
        <div class="footer">
            <p>
                &copy; 2023 Glance Design Dashboard. All Rights Reserved | Design by
                <a href="https://w3layouts.com/" target="_blank">Minh Chien</a>
            </p>
        </div>
        <!--//footer-->
        </div>
        // sort jquery ui 
       
        <!-- new added graphs chart js-->
        
        <script src="{{ asset('backend/js/Chart.bundle.js') }}"></script>
        <script src="{{ asset('backend/js/utils.js') }}"></script>
        <script>
            $('.show-video').click(function() {
                var movie_id = $(this).data('movie_video_id');
                var episode_id = $(this).data('episode_id');
                $.ajax({
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    url: "{{ route('watchVideo') }}",
                    method: "POST",
                    dataType: "JSON",
                    data: {
                        movie_id: movie_id,
                        episode_id: episode_id
                    },
                    success: function(data) {
                        $('#video_title').html(data.video_title);
                        $('#video_link').html(data.video_link);
                        $('#video_description').html(data.video_description);
                        $('#video_modal').modal('show');
                    }
                })
            })
        </script>
        <script>
            var MONTHS = [
                'January',
                'February',
                'March',
                'April',
                'May',
                'June',
                'July',
                'August',
                'September',
                'October',
                'November',
                'December',
            ];
            var color = Chart.helpers.color;
            var barChartData = {
                labels: [
                    'January',
                    'February',
                    'March',
                    'April',
                    'May',
                    'June',
                    'July',
                ],
                datasets: [{
                        label: 'Dataset 1',
                        backgroundColor: color(window.chartColors.red)
                            .alpha(0.5)
                            .rgbString(),
                        borderColor: window.chartColors.red,
                        borderWidth: 1,
                        data: [
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                        ],
                    },
                    {
                        label: 'Dataset 2',
                        backgroundColor: color(window.chartColors.blue)
                            .alpha(0.5)
                            .rgbString(),
                        borderColor: window.chartColors.blue,
                        borderWidth: 1,
                        data: [
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                            randomScalingFactor(),
                        ],
                    },
                ],
            };

            window.onload = function() {
                var ctx = document.getElementById('canvas').getContext('2d');
                window.myBar = new Chart(ctx, {
                    type: 'bar',
                    data: barChartData,
                    options: {
                        responsive: true,
                        legend: {
                            position: 'top',
                        },
                        title: {
                            display: true,
                            text: 'Chart.js Bar Chart',
                        },
                    },
                });
            };

            document
                .getElementById('randomizeData')
                .addEventListener('click', function() {
                    var zero = Math.random() < 0.2 ? true : false;
                    barChartData.datasets.forEach(function(dataset) {
                        dataset.data = dataset.data.map(function() {
                            return zero ? 0.0 : randomScalingFactor();
                        });
                    });
                    window.myBar.update();
                });

            var colorNames = Object.keys(window.chartColors);
            document
                .getElementById('addDataset')
                .addEventListener('click', function() {
                    var colorName =
                        colorNames[barChartData.datasets.length % colorNames.length];
                    var dsColor = window.chartColors[colorName];
                    var newDataset = {
                        label: 'Dataset ' + barChartData.datasets.length,
                        backgroundColor: color(dsColor).alpha(0.5).rgbString(),
                        borderColor: dsColor,
                        borderWidth: 1,
                        data: [],
                    };

                    for (var index = 0; index < barChartData.labels.length; ++index) {
                        newDataset.data.push(randomScalingFactor());
                    }

                    barChartData.datasets.push(newDataset);
                    window.myBar.update();
                });

            document.getElementById('addData').addEventListener('click', function() {
                if (barChartData.datasets.length > 0) {
                    var month = MONTHS[barChartData.labels.length % MONTHS.length];
                    barChartData.labels.push(month);

                    for (var index = 0; index < barChartData.datasets.length; ++index) {
                        //window.myBar.addData(randomScalingFactor(), index);
                        barChartData.datasets[index].data.push(randomScalingFactor());
                    }

                    window.myBar.update();
                }
            });

            document
                .getElementById('removeDataset')
                .addEventListener('click', function() {
                    barChartData.datasets.splice(0, 1);
                    window.myBar.update();
                });

            document
                .getElementById('removeData')
                .addEventListener('click', function() {
                    barChartData.labels.splice(-1, 1); // remove the label first

                    barChartData.datasets.forEach(function(dataset, datasetIndex) {
                        dataset.data.pop();
                    });

                    window.myBar.update();
                });
        </script>
        <!-- new added graphs chart js-->
        <!-- Classie -->
        <!-- for toggle left push menu script -->
        <script src="{{ asset('backend/js/classie.js') }}"></script>
        <script>
            var menuLeft = document.getElementById('cbp-spmenu-s1'),
                showLeftPush = document.getElementById('showLeftPush'),
                body = document.body;

            showLeftPush.onclick = function() {
                classie.toggle(this, 'active');
                classie.toggle(body, 'cbp-spmenu-push-toright');
                classie.toggle(menuLeft, 'cbp-spmenu-open');
                disableOther('showLeftPush');
            };

            function disableOther(button) {
                if (button !== 'showLeftPush') {
                    classie.toggle(showLeftPush, 'disabled');
                }
            }
        </script>
        <!-- //Classie -->
        <!-- //for toggle left push menu script -->
        <!--scrolling js-->
        <script src="{{ asset('backend/js/jquery.nicescroll.js') }}"></script>
        <script src="{{ asset('backend/js/scripts.js') }}"></script>
        <!--//scrolling js-->
        <!-- side nav js -->
        <script src="{{ asset('backend/js/SidebarNav.min.js') }}" type="text/javascript"></script>
        <script>
            $('.sidebar-menu').SidebarNav();
        </script>
        <!-- //side nav js -->
        <!-- for index page weekly sales java script -->
        <script src="{{ asset('backend/js/SimpleChart.js') }}"></script>
        <script>
            var graphdata1 = {
                linecolor: '#CCA300',
                title: 'Monday',
                values: [{
                        X: '6:00',
                        Y: 10.0
                    },
                    {
                        X: '7:00',
                        Y: 20.0
                    },
                    {
                        X: '8:00',
                        Y: 40.0
                    },
                    {
                        X: '9:00',
                        Y: 34.0
                    },
                    {
                        X: '10:00',
                        Y: 40.25
                    },
                    {
                        X: '11:00',
                        Y: 28.56
                    },
                    {
                        X: '12:00',
                        Y: 18.57
                    },
                    {
                        X: '13:00',
                        Y: 34.0
                    },
                    {
                        X: '14:00',
                        Y: 40.89
                    },
                    {
                        X: '15:00',
                        Y: 12.57
                    },
                    {
                        X: '16:00',
                        Y: 28.24
                    },
                    {
                        X: '17:00',
                        Y: 18.0
                    },
                    {
                        X: '18:00',
                        Y: 34.24
                    },
                    {
                        X: '19:00',
                        Y: 40.58
                    },
                    {
                        X: '20:00',
                        Y: 12.54
                    },
                    {
                        X: '21:00',
                        Y: 28.0
                    },
                    {
                        X: '22:00',
                        Y: 18.0
                    },
                    {
                        X: '23:00',
                        Y: 34.89
                    },
                    {
                        X: '0:00',
                        Y: 40.26
                    },
                    {
                        X: '1:00',
                        Y: 28.89
                    },
                    {
                        X: '2:00',
                        Y: 18.87
                    },
                    {
                        X: '3:00',
                        Y: 34.0
                    },
                    {
                        X: '4:00',
                        Y: 40.0
                    },
                ],
            };
            var graphdata2 = {
                linecolor: '#00CC66',
                title: 'Tuesday',
                values: [{
                        X: '6:00',
                        Y: 100.0
                    },
                    {
                        X: '7:00',
                        Y: 120.0
                    },
                    {
                        X: '8:00',
                        Y: 140.0
                    },
                    {
                        X: '9:00',
                        Y: 134.0
                    },
                    {
                        X: '10:00',
                        Y: 140.25
                    },
                    {
                        X: '11:00',
                        Y: 128.56
                    },
                    {
                        X: '12:00',
                        Y: 118.57
                    },
                    {
                        X: '13:00',
                        Y: 134.0
                    },
                    {
                        X: '14:00',
                        Y: 140.89
                    },
                    {
                        X: '15:00',
                        Y: 112.57
                    },
                    {
                        X: '16:00',
                        Y: 128.24
                    },
                    {
                        X: '17:00',
                        Y: 118.0
                    },
                    {
                        X: '18:00',
                        Y: 134.24
                    },
                    {
                        X: '19:00',
                        Y: 140.58
                    },
                    {
                        X: '20:00',
                        Y: 112.54
                    },
                    {
                        X: '21:00',
                        Y: 128.0
                    },
                    {
                        X: '22:00',
                        Y: 118.0
                    },
                    {
                        X: '23:00',
                        Y: 134.89
                    },
                    {
                        X: '0:00',
                        Y: 140.26
                    },
                    {
                        X: '1:00',
                        Y: 128.89
                    },
                    {
                        X: '2:00',
                        Y: 118.87
                    },
                    {
                        X: '3:00',
                        Y: 134.0
                    },
                    {
                        X: '4:00',
                        Y: 180.0
                    },
                ],
            };
            var graphdata3 = {
                linecolor: '#FF99CC',
                title: 'Wednesday',
                values: [{
                        X: '6:00',
                        Y: 230.0
                    },
                    {
                        X: '7:00',
                        Y: 210.0
                    },
                    {
                        X: '8:00',
                        Y: 214.0
                    },
                    {
                        X: '9:00',
                        Y: 234.0
                    },
                    {
                        X: '10:00',
                        Y: 247.25
                    },
                    {
                        X: '11:00',
                        Y: 218.56
                    },
                    {
                        X: '12:00',
                        Y: 268.57
                    },
                    {
                        X: '13:00',
                        Y: 274.0
                    },
                    {
                        X: '14:00',
                        Y: 280.89
                    },
                    {
                        X: '15:00',
                        Y: 242.57
                    },
                    {
                        X: '16:00',
                        Y: 298.24
                    },
                    {
                        X: '17:00',
                        Y: 208.0
                    },
                    {
                        X: '18:00',
                        Y: 214.24
                    },
                    {
                        X: '19:00',
                        Y: 214.58
                    },
                    {
                        X: '20:00',
                        Y: 211.54
                    },
                    {
                        X: '21:00',
                        Y: 248.0
                    },
                    {
                        X: '22:00',
                        Y: 258.0
                    },
                    {
                        X: '23:00',
                        Y: 234.89
                    },
                    {
                        X: '0:00',
                        Y: 210.26
                    },
                    {
                        X: '1:00',
                        Y: 248.89
                    },
                    {
                        X: '2:00',
                        Y: 238.87
                    },
                    {
                        X: '3:00',
                        Y: 264.0
                    },
                    {
                        X: '4:00',
                        Y: 270.0
                    },
                ],
            };
            var graphdata4 = {
                linecolor: 'Random',
                title: 'Thursday',
                values: [{
                        X: '6:00',
                        Y: 300.0
                    },
                    {
                        X: '7:00',
                        Y: 410.98
                    },
                    {
                        X: '8:00',
                        Y: 310.0
                    },
                    {
                        X: '9:00',
                        Y: 314.0
                    },
                    {
                        X: '10:00',
                        Y: 310.25
                    },
                    {
                        X: '11:00',
                        Y: 318.56
                    },
                    {
                        X: '12:00',
                        Y: 318.57
                    },
                    {
                        X: '13:00',
                        Y: 314.0
                    },
                    {
                        X: '14:00',
                        Y: 310.89
                    },
                    {
                        X: '15:00',
                        Y: 512.57
                    },
                    {
                        X: '16:00',
                        Y: 318.24
                    },
                    {
                        X: '17:00',
                        Y: 318.0
                    },
                    {
                        X: '18:00',
                        Y: 314.24
                    },
                    {
                        X: '19:00',
                        Y: 310.58
                    },
                    {
                        X: '20:00',
                        Y: 312.54
                    },
                    {
                        X: '21:00',
                        Y: 318.0
                    },
                    {
                        X: '22:00',
                        Y: 318.0
                    },
                    {
                        X: '23:00',
                        Y: 314.89
                    },
                    {
                        X: '0:00',
                        Y: 310.26
                    },
                    {
                        X: '1:00',
                        Y: 318.89
                    },
                    {
                        X: '2:00',
                        Y: 518.87
                    },
                    {
                        X: '3:00',
                        Y: 314.0
                    },
                    {
                        X: '4:00',
                        Y: 310.0
                    },
                ],
            };
            var Piedata = {
                linecolor: 'Random',
                title: 'Profit',
                values: [{
                        X: 'Monday',
                        Y: 50.0
                    },
                    {
                        X: 'Tuesday',
                        Y: 110.98
                    },
                    {
                        X: 'Wednesday',
                        Y: 70.0
                    },
                    {
                        X: 'Thursday',
                        Y: 204.0
                    },
                    {
                        X: 'Friday',
                        Y: 80.25
                    },
                    {
                        X: 'Saturday',
                        Y: 38.56
                    },
                    {
                        X: 'Sunday',
                        Y: 98.57
                    },
                ],
            };
            $(function() {
                $('#Bargraph').SimpleChart({
                    ChartType: 'Bar',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata4, graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
                $('#sltchartype').on('change', function() {
                    $('#Bargraph').SimpleChart('ChartType', $(this).val());
                    $('#Bargraph').SimpleChart('reload', 'true');
                });
                $('#Hybridgraph').SimpleChart({
                    ChartType: 'Hybrid',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata4],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
                $('#Linegraph').SimpleChart({
                    ChartType: 'Line',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: false,
                    data: [graphdata4, graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
                $('#Areagraph').SimpleChart({
                    ChartType: 'Area',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata4, graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
                $('#Scatterredgraph').SimpleChart({
                    ChartType: 'Scattered',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata4, graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
                $('#Piegraph').SimpleChart({
                    ChartType: 'Pie',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    showpielables: true,
                    data: [Piedata],
                    legendsize: '250',
                    legendposition: 'right',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });

                $('#Stackedbargraph').SimpleChart({
                    ChartType: 'Stacked',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });

                $('#StackedHybridbargraph').SimpleChart({
                    ChartType: 'StackedHybrid',
                    toolwidth: '50',
                    toolheight: '25',
                    axiscolor: '#E6E6E6',
                    textcolor: '#6E6E6E',
                    showlegends: true,
                    data: [graphdata3, graphdata2, graphdata1],
                    legendsize: '140',
                    legendposition: 'bottom',
                    xaxislabel: 'Hours',
                    title: 'Weekly Profit',
                    yaxislabel: 'Profit in $',
                });
            });
        </script>
        <script src="{{ asset('backend/js/bootstrap.js') }}"></script>
        <script src="//cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

        <script>
            let table = new DataTable('#myTable');
            let datatable = new DataTable('#dataTable');
            window.$('#myTable').DataTable();
        </script>
        <script>
            $('.select-movie').change(function() {
                var id = $(this).val();
                $.ajax({
                    url: "{{ route('selectEpisode') }}",
                    method: "GET",
                    data: {
                        id: id,
                    },
                    success: function(data) {
                        $('#show_movie').html(data);
                    }
                })
            })
        </script>

        <script>
            $('.category_choose').change(function() {
                var category_id = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('chooseCategory') }}",
                    method: "GET",
                    data: {
                        category_id: category_id,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })

            $('.country_choose').change(function() {
                var country_id = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('chooseCountry') }}",
                    method: "GET",
                    data: {
                        country_id: country_id,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })


            $('.movie-about').change(function() {
                var movie_about = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('aboutMovie') }}",
                    method: "GET",
                    data: {
                        movie_about: movie_about,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })

            $('.movie_subtitle').change(function() {
                var movie_about = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('statusMovie') }}",
                    method: "GET",
                    data: {
                        status: status,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })

            $('.movie_hot').change(function() {
                var movie_hot = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('hotMovie') }}",
                    method: "GET",
                    data: {
                        movie_hot: movie_hot,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })

            $('.movie_subtitle').change(function() {
                var movie_subtitle = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('subtitleMovie') }}",
                    method: "GET",
                    data: {
                        movie_subtitle: movie_subtitle,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })


            $('.movie_resolution').change(function() {
                var movie_resolution = $(this).val();
                var movie_id = $(this).attr('id');
                $.ajax({
                    url: "{{ route('resolutionMovie') }}",
                    method: "GET",
                    data: {
                        movie_resolution: movie_resolution,
                        movie_id: movie_id,
                    },
                    success: function(data) {
                        alert("Thay đổi thành công");
                        location.reload();
                    }
                })
            })

            $(document).on('change', '.image-movie', function() {
                var movie_id = $(this).data('movie_id');
                var files = $('#file-' + movie_id)[0].files;
                var image = document.getElementById('file-'+ movie_id).files[0];
                var form_data = new FormData();
                form_data.append("file", document.getElementById('file-'+ movie_id).files[0]);
                form_data.append("movie_id", movie_id);
                $.ajax({
                    url:"{{ route('updateImageMovie') }}",
                    method:"POST",
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    data:form_data,
                    contentType: false,
                    cache: false,
                    processData: false,
                    success: function(data) {
                        location.reload();
                    }
                })

            })

            $('.select-year').change(function() {
                let year = $(this).find(':selected').val();
                let idMovie = $(this).attr('id');
                let _token = $('input[name="_token"]').val();
                $.ajax({
                    url: "{{ route('updateYearMovie') }}",
                    method: "POST",
                    data: {
                        year: year,
                        idMovie: idMovie,
                        _token: _token,
                    },
                    success: function(data) {
                        alert("Thay đổi năm " + year + " thành công");
                        location.reload();
                    }
                })
            })
            $('.select-season').change(function() {
                let season = $(this).find(':selected').val();
                let idMovie = $(this).attr('id');
                let _token = $('input[name="_token"]').val();
                $.ajax({
                    url: "{{ route('updateSeasonMovie') }}",
                    method: "POST",
                    data: {
                        season: season,
                        idMovie: idMovie,
                        _token: _token,
                    },
                    success: function(data) {
                        alert("Thay đổi season: " + season + " thành công");
                        location.reload();
                    }
                })
            })
        </script>
        <script>
            $('.leenchDetail').click(function(){
                let slug = $(this).data('movie_slug');
                $.ajax({
                    url: "{{ route('detailLeechMovieModal') }}",
                    method: "POST",
                    dataType: "JSON",
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    data: {
                        slug:slug,
                    },
                    success: function(data) {
                       $('#content-title').html(data.content_title);
                       $('#content-detail').html(data.content_detail);

                    }
                })
            })    
            $('.leenchEpisodeMovie').click(function(){
                let slug = $(this).data('movie_slug');
                $.ajax({
                    url: "{{ route('addLeechMovieModal') }}",
                    method: "POST",
                    dataType: "JSON",
                    headers: {
                        'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                    },
                    data: {
                        slug:slug,
                    },
                    success: function(data) {
                       $('#content-title-episode').html(data.content_title_episode);
                       $('#content-detail-episode').html(data.content_detail_episode);
                    }
                })
                
            })    

            
        </script>

        <script>
            $('#sort-table-category').sortable({
                placeholder: 'ui-state-highlight',
                update: function(event, ui) {
                    let arrId = [];
                    $('#sort-table-category tr').each(function() {
                        arrId.push($(this).attr('id'));
                    })
                    $.ajax({
                        headers: {
                            'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
                        },
                        url: "{{ route('sortCategory') }}",
                        method: "POST",
                        data: {
                            arrId: arrId
                        },
                        success: function(data) {
                            alert("Đổi vị trí thành công");
                            location.reload();
                        }
                    })
                }
            })
        </script>

        <script>
            function changeToSlug() {
                var slug;

                //Lấy text từ thẻ input title 
                slug = document.getElementById("slug").value;
                slug = slug.toLowerCase();
                //Đổi ký tự có dấu thành không dấu
                slug = slug.replace(/á|à|ả|ạ|ã|ă|ắ|ằ|ẳ|ẵ|ặ|â|ấ|ầ|ẩ|ẫ|ậ/gi, 'a');
                slug = slug.replace(/é|è|ẻ|ẽ|ẹ|ê|ế|ề|ể|ễ|ệ/gi, 'e');
                slug = slug.replace(/i|í|ì|ỉ|ĩ|ị/gi, 'i');
                slug = slug.replace(/ó|ò|ỏ|õ|ọ|ô|ố|ồ|ổ|ỗ|ộ|ơ|ớ|ờ|ở|ỡ|ợ/gi, 'o');
                slug = slug.replace(/ú|ù|ủ|ũ|ụ|ư|ứ|ừ|ử|ữ|ự/gi, 'u');
                slug = slug.replace(/ý|ỳ|ỷ|ỹ|ỵ/gi, 'y');
                slug = slug.replace(/đ/gi, 'd');
                //Xóa các ký tự đặt biệt
                slug = slug.replace(/\`|\~|\!|\@|\#|\||\$|\%|\^|\&|\*|\(|\)|\+|\=|\,|\.|\/|\?|\>|\<|\'|\"|\:|\;|_/gi, '');
                //Đổi khoảng trắng thành ký tự gạch ngang
                slug = slug.replace(/ /gi, "-");
                //Đổi nhiều ký tự gạch ngang liên tiếp thành 1 ký tự gạch ngang
                //Phòng trường hợp người nhập vào quá nhiều ký tự trắng
                slug = slug.replace(/\-\-\-\-\-/gi, '-');
                slug = slug.replace(/\-\-\-\-/gi, '-');
                slug = slug.replace(/\-\-\-/gi, '-');
                slug = slug.replace(/\-\-/gi, '-');
                //Xóa các ký tự gạch ngang ở đầu và cuối
                slug = '@' + slug + '@';
                slug = slug.replace(/\@\-|\-\@|\@/gi, '');
                //In slug ra textbox có id “slug”
                document.getElementById('convert_slug').value = slug;
            }
        </script>
        


    </body>

    </html>
