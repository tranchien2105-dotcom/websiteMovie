<?php

use Illuminate\Support\Facades\Storage;
use App\Models\Category;
use App\Models\Country;
use App\Models\Genre;
use App\Models\Movie;

function getMenuTopSidebar($name)
{
    $listCategory = Category::where('category_status', 1)->orderBy('category_position', 'ASC')->get();
    $listGenre    = Genre::where('genre_status', 1)->orderBy('genre_id', 'DESC')->get();
    $listCountry  = Country::where('country_status', 1)->orderBy('country_id', 'DESC')->get();
    $listHotSideBar = Movie::where('movie_hot', 1)
        ->where('movie_status', 1)
        ->orderBy('created_at', 'DESC')
        ->take(10)
        ->get();
    $listTrailerSideBar = Movie::where('movie_resolution', 5)
        ->where('movie_status', 1)
        ->orderBy('created_at', 'DESC')
        ->take(10)
        ->get();
    if ($name == 'category') {
        return $listCategory;
    } else if ($name == 'genre') {
        return $listGenre;
    } else if ($name == 'country') {
        return $listCountry;
    } else if ($name == 'hot-sidebar') {
        return $listHotSideBar;
    } else if ($name == 'trailer-sidebar') {
        return $listTrailerSideBar;
    }
}
function createImage($getImage)
{
    $path = 'uploads/movie/';
    $randomNumber = uniqid();
    if ($getImage) {
        $getNameImage = $getImage->getClientOriginalName();
        $setNameImage = $randomNumber . "-" . $getNameImage;
        $getImage->move($path, $setNameImage);
    } else {
        $setNameImage = '';
    }
    return $path . $setNameImage;
}
