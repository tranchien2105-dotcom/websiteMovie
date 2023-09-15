<?php

namespace App\Providers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Genre;
use App\Models\Movie;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;
use App\Models\Info;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        $getInfor = Info::first();
        $countCategory = Category::all()->count();
        $countGenre = Genre::all()->count();
        $countCountry = Country::all()->count();
        $countMovie = Movie::all()->count();

        View::share([
            'getInfor' => $getInfor,
            'countCategory' => $countCategory,
            'countGenre' => $countGenre,
            'countCountry' => $countCountry,
            'countMovie' => $countMovie
        ]);
    }
}