<?php

use App\Http\Controllers\CategoryController;
use App\Http\Controllers\CountryController;
use App\Http\Controllers\EpisodeController;
use App\Http\Controllers\GenreController;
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
Route::get('/xem-phim/{slug}.html', [LayoutController::class, 'watch'])->name('watch');
Route::get('/tap-phim.html', [LayoutController::class, 'episode'])->name('episode');
Route::get('/name-phim/{year}.html', [LayoutController::class, 'yearMovie'])->name('yearMovie');
Route::get('/tu-khoa/{tags}.html',[LayoutController::class, 'tagsMovie'])->name('tagsMovie');
Route::post('/loc-phim-topbar.html',[LayoutController::class,'filterMovie'])->name('filterMovie');
Route::get('/tim-kiem-phim.html',[LayoutController::class,'searchMovie'])->name('searchMovie');


Auth::routes();
Route::get('/home', [App\Http\Controllers\HomeController::class, 'index'])->name('home');

Route::resource('category', CategoryController::class);
Route::resource('genre', GenreController::class);
Route::resource('country', CountryController::class);

Route::resource('episode', EpisodeController::class);
Route::get('/select-movie', [EpisodeController::class, 'selectEpisode'])->name('selectEpisode');

Route::resource('movie', MovieController::class);
Route::post('/update-year-movie',[MovieController::class,'updateYearMovie'])->name('updateYearMovie');
Route::post('/update-season-movie',[MovieController::class,'updateSeasonMovie'])->name('updateSeasonMovie');
Route::post('/sortCategory',[CategoryController::class,'sortCategory'])->name('sortCategory');