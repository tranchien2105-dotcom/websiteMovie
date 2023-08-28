<?php

use App\Http\Controllers\CategoryController;
use App\Http\Controllers\CountryController;
use App\Http\Controllers\EpisodeController;
use App\Http\Controllers\GenreController;
use App\Http\Controllers\InforController;
use App\Http\Controllers\LayoutController;
use App\Http\Controllers\MovieController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;


/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', [LayoutController::class, 'home'])->name('layout');
Route::get('/phim/{slug}.html', [LayoutController::class, 'movie'])->name('movie');
Route::get('/danh-muc/{slug}.html', [LayoutController::class, 'category'])->name('category');
Route::get('/the-loai/{slug}.html', [LayoutController::class, 'genre'])->name('genre');
Route::get('/quoc-gia/{slug}.html', [LayoutController::class, 'country'])->name('country');
Route::get('/xem-phim/{slug}/{ep}.html', [LayoutController::class, 'watch']);
Route::get('/tap-phim.html', [LayoutController::class, 'episode'])->name('sotap');
Route::get('/name-phim/{year}.html', [LayoutController::class, 'yearMovie'])->name('yearMovie');
Route::get('/tu-khoa/{tags}.html', [LayoutController::class, 'tagsMovie'])->name('tagsMovie');
Route::post('/loc-phim-topbar.html', [LayoutController::class, 'filterMovie'])->name('filterMovie');
Route::get('/tim-kiem-phim.html', [LayoutController::class, 'searchMovie'])->name('searchMovie');
Route::get('/loc-phim.html', [LayoutController::class, 'findMovie'])->name('findMovie');



Auth::routes();
Route::get('/home', [App\Http\Controllers\HomeController::class, 'index'])->name('home');

Route::resource('category', CategoryController::class);
Route::resource('genre', GenreController::class);
Route::resource('country', CountryController::class);

Route::resource('episode', EpisodeController::class);
Route::get('/select-movie', [EpisodeController::class, 'selectEpisode'])->name('selectEpisode');
Route::get('/add-episode/{id}', [EpisodeController::class, 'addEpisode'])->name('addEpisode');


Route::resource('movie', MovieController::class);
Route::resource('info', InforController::class);
Route::post('/update-year-movie', [MovieController::class, 'updateYearMovie'])->name('updateYearMovie');
Route::post('/update-season-movie', [MovieController::class, 'updateSeasonMovie'])->name('updateSeasonMovie');
Route::get('/choose-category-movie', [MovieController::class, 'chooseCategory'])->name('chooseCategory');
Route::get('/choose-country-movie', [MovieController::class, 'chooseCountry'])->name('chooseCountry');
Route::get('/status-movie', [MovieController::class, 'statusMovie'])->name('statusMovie');
Route::get('/about-movie', [MovieController::class, 'aboutMovie'])->name('aboutMovie');
Route::get('/subtitle-movie', [MovieController::class, 'subtitleMovie'])->name('subtitleMovie');
Route::get('/hot-movie', [MovieController::class, 'hotMovie'])->name('hotMovie');
Route::get('/resolution-movie', [MovieController::class, 'resolutionMovie'])->name('resolutionMovie');
Route::post('/update-image-movie', [MovieController::class, 'updateImageMovie'])->name('updateImageMovie');
Route::post('/add-rating-movie', [MovieController::class, 'addRating'])->name('addRating');







Route::post('/sortCategory', [CategoryController::class, 'sortCategory'])->name('sortCategory');


