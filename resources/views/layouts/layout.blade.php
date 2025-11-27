<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="utf-8" />
    <meta content="width=device-width,initial-scale=1.0, maximum-scale=1.0, user-scalable=no" name="viewport" />
    <meta name="theme-color" content="#234556">
    <meta http-equiv="Content-Language" content="vi" />
    <meta content="VN" name="geo.region" />
    <meta name="DC.language" scheme="utf-8" content="vi" />
    <meta name="language" content="Việt Nam">
    <meta name="csrf-token" content="{{ csrf_token() }}">


    <link rel="shortcut icon" href="{{ asset("$getInfor->info_logo")}}" type="image/x-icon" />
    <meta name="revisit-after" content="1 days" />
    <meta name='robots' content='index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1' />
    <title>{{ $metaTitle ?? '' }}</title>
    <meta name="description" content="{{ $metaDescription ?? '' }}" />
    <link rel="canonical" href="{{ Request::url() }}">
    <link rel="next" href="" />
    <meta property="og:locale" content="vi_VN" />
    <meta property="og:title" content="{{ $metaTitle ?? '' }}" />
    <meta property="og:description" content="{{ $metaDescription ?? '' }}" />
    <meta property="og:url" content="{{ Request::url() }}" />
    <meta property="og:site_name" content="{{ $metaTitle ?? '' }}" />
    <meta property="og:image" content="{{url($metaImage ?? '')}}" />
    @include('layouts.css')
</head>

<body class="home blog halimthemes halimmovies" data-masonry="">
    @include('layouts.header')
    @include('layouts.navbar')

    <div class="container">
        <div class="row fullwith-slider"></div>
    </div>
    <div class="container">
        @yield('content')
        @include('layouts.page.banner')
    </div>
    <div class="clearfix"></div>
        @include('layouts.footer')
    <div id='easy-top'></div>
    @include('layouts.js')
</body>

</html>