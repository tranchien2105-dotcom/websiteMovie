<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Episode;
use App\Models\Genre;
use App\Models\Move_Genre;
use App\Models\Movie;
use App\Models\Movie_Category;
use App\Models\Rating;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;

class MovieController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $listMovie = Movie::with('category', 'movie_genre', 'country', 'genre')
            ->withCount('episode')
            ->orderBy('created_at', 'DESC')
            ->get();
        $destinationPath = public_path() . "/json/";
        if (!is_dir($destinationPath)) {
            mkdir($destinationPath, 0777, true);
        }
        File::put($destinationPath . 'movie.json', json_encode($listMovie));
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre = Genre::all();
        $listCategory = Category::pluck('category_title', 'category_id');
        return view('admin.movie.list', [
            'listMovie' => $listMovie,
            'listCountry' => $listCountry,
            'listGenre' => $listGenre,
            'listCategory' => $listCategory,
        ]);
    }

    public function resortingCategory(Request $request)
    {
        $data = $request->all();
        foreach ($data['arrayId'] as $key => $value) {
            $getCategory = Category::find($value);
            $getCategory->category_position = $key;
            $getCategory->save();
        }
    }

    public function resortingMovie(Request $request)
    {
        $data = $request->all();
        foreach ($data['arrayMovie'] as $key => $value) {
            $getMovie = Movie::find($value);
            $getMovie->movie_position = $key;
            $getMovie->save();
        }
    }

    public function sortMovie()
    {
        $getMovieCategory = Category::with('movie')
            ->where('category_status', 1)
            ->orderBy('category_position', 'ASC')
            ->get();
        return view('admin.movie.sort', [
            'getMovieCategory' => $getMovieCategory,
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $listMovie = Movie::with('category', 'movie_genre', 'country', 'genre', 'episode')
            ->withCount('episode')
            ->orderBy('created_at', 'DESC')
            ->get();
        $destinationPath = public_path() . "/json/";
        if (!is_dir($destinationPath)) {
            mkdir($destinationPath, 0777, true);
        }
        File::put($destinationPath . 'movie.json', json_encode($listMovie));
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre = Genre::all();
        $listCategory = Category::all();
        return view('admin.movie.create', [
            'listMovie' => $listMovie,
            'listCountry' => $listCountry,
            'listGenre' => $listGenre,
            'listCategory' => $listCategory,
        ]);
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $data = $request->all();
        $validation = $request->validate([
            'title' => 'required|max:255',
            'description' => 'required',
            'status' => 'required',
            'slug' => 'required',
            'title_en' => 'required',
            'time' => 'required',
            'image' => 'required',
        ], [
            'title.required' => 'Chưa nhập tên thể loại',
            'description.required' => 'Chưa nhập miêu tả',
            'status.required' => 'Chưa nhập trạng thái',
            'slug.required' => 'Chưa nhập slug',
            'title_en.required' => 'Chưa nhập tiêu đề tiếng anh',
            'time.required' => 'Chưa nhập thời lượng phim',
            'image.required' => 'Chưa nhập hình ảnh',
        ]);
        $movie = [
            'movie_title' => $data['title'],
            'movie_en' => $data['title_en'],
            'movie_description' => $data['description'],
            'movie_status' => $data['status'],
            'movie_tags' => $data['tags'],
            'movie_slug' => $data['slug'],
            'sotap' => $data['sotap'],
            'movie_resolution' => $data['resolution'],
            'movie_time' => $data['time'],
            'movie_about' => $data['about'],
            'movie_trailer' => $data['trailer'],
            'movie_subtitle' => $data['subtitle'],
            'movie_image' => createImage($request->file('image')),
            'movie_hot' => $data['hot'],
            'genre_id' => $data['genre'][0],
            'country_id' => $data['country'],
            'category_id' => $data['category'][0],
            'movie_count_views' => rand(100, 99999),
        ];
        $getIdMovie = Movie::insertGetId($movie);
        Movie::where('movie_id', $getIdMovie)->update(['movie_postion' => $getIdMovie]);
        foreach ($data['genre'] as $value) {
            Move_Genre::insert([
                'genre_id' => $value,
                'movie_id' => $getIdMovie
            ]);
        }
        foreach ($data['category'] as $value) {
            Movie_Category::insert([
                'category_id' => $value,
                'movie_id' => $getIdMovie
            ]);
        }
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);

        return redirect()->route('movie.index');
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $listMovie = Movie::with('category', 'movie_genre', 'country', 'episode')
            ->orderBy('created_at', 'DESC')
            ->get();
        $listCountry = Country::pluck('country_title', 'country_id');
        $listGenre = Genre::all();
        $lisCategory = Category::all();
        $getMovie = Movie::where('movie_id', $id)->first();
        $getGenreMovie = $getMovie->movie_genre;
        $getCategoryMovie = $getMovie->movie_category;
        return view('admin.movie.create', [
            'listMovie' => $listMovie,
            'listCountry' => $listCountry,
            'listGenre' => $listGenre,
            'listCategory' => $lisCategory,
            'getGenreMovie' => $getGenreMovie,
            'getCategoryMovie' => $getCategoryMovie,
            'movie' => $getMovie,
        ]);
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $data = $request->all();
        $getMovie = Movie::where('movie_id', $id)->first();
        $getImageMovie = $getMovie['movie_image'];
        $getFileImage = $request->file('image');
        if (!$getFileImage) {
            $getFileImage = $getMovie['movie_image'];
        } else {
            if ($getImageMovie) {
                unlink("$getImageMovie");
            }
            $getFileImage = createImage($request->file('image'));
        }

        $movie = Movie::where('movie_id', $id)->first();
        $movie->movie_title = $data['title'];
        $movie->movie_description = $data['description'];
        $movie->movie_resolution = $data['resolution'];
        $movie->movie_subtitle = $data['subtitle'];
        $movie->movie_status = $data['status'];
        $movie->sotap = $data['sotap'];
        $movie->movie_about = $data['about'];
        $movie->movie_time = $data['time'];
        $movie->movie_en = $data['title_en'];
        $movie->movie_trailer = $data['trailer'];
        $movie->movie_tags = $data['tags'];
        $movie->movie_hot = $data['hot'];
        $movie->movie_slug = $data['slug'];
        $movie->movie_image = $getFileImage;
        $movie->country_id = $data['country'];
        $movie->created_at = Carbon::now('Asia/Ho_Chi_Minh');
        $movie->updated_at = Carbon::now('Asia/Ho_Chi_Minh');
        foreach ($data['genre'] as $value) {
            $movie->genre_id = $value[0];
        }
        foreach ($data['category'] as $value) {
            $movie->category_id = $value[0];
        }
        $movie->movie_genre()->sync($data['genre']);
        $movie->movie_category()->sync($data['category']);
        $movie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('movie.index');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $getMovie = Movie::where('movie_id', $id)->first();
        $getImageMovie = $getMovie['movie_image'];
        if (file_exists($getImageMovie)) {
            unlink("$getImageMovie");
        }
        Move_Genre::whereIn('movie_id', [$getMovie->movie_id])->delete();
        Episode::whereIn('movie_id', [$getMovie->movie_id])->delete();
        Movie::where('movie_id', $id)->delete();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('movie.index');
    }

    public function updateYearMovie(Request $request)
    {
        $data = $request->all();
        Movie::where('movie_id', $data['idMovie'])->update([
            'movie_year' => $data['year'],
        ]);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function updateSeasonMovie(Request $request)
    {
        $data = $request->all();
        Movie::where('movie_id', $data['idMovie'])->update([
            'movie_season' => $data['season'],
        ]);
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function chooseCategory(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->category_id = $data['category_id'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function chooseCountry(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->country_id = $data['country_id'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function statusMovie(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->movie_status = $data['status'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function aboutMovie(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->movie_about = $data['movie_about'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function subtitleMovie(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->movie_subtitle = $data['movie_subtitle'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function hotMovie(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->movie_hot = $data['movie_hot'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function resolutionMovie(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getMovie->movie_resolution = $data['movie_resolution'];
        $getMovie->save();
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
    }

    public function updateImageMovie(Request $request)
    {
        $getImage = $request->file('file');
        $movieId = $request->movie_id;
        if ($getImage) {
            // Tìm và xoá ảnh cũ
            $getMovie = Movie::find($movieId);
            // Xoá ảnh cũ
            if (isset($getImage->movie_image))
                unlink($getMovie->movie_image);
            // Lấy tên ảnh mới
            $getNameImage = $getImage->getClientOriginalName(); // Lấy được tên ảnh 323sdsd22.jpg
            $setNameImage = current(explode('.', $getNameImage)); // Lấy tên ảnh trước đuôi .jpg => 323sdsd22 
            // Đặt tên cho ảnh mới:  Tên ảnh + số random + đuôi ảnh (323sdsd22 + 4313 + .jpg)
            $setNewNameImage = $setNameImage . rand(0, 9999) . '.' . $getImage->guessClientExtension();
            // Di chuyển ảnh mới vào folder có sẵn 
            $getImage->move('uploads/movie/', $setNewNameImage);
            // Lưu tên ảnh vào database
            $getMovie->movie_image = 'uploads/movie/' . $setNewNameImage;
            $getMovie->save();
            toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        }
    }

    public function addRating(Request $request)
    {
        $data = $request->all();
        $ipAddress = $request->ip();
        $countRating = Rating::where('movie_id', $data['movie_id'])
            ->where('ip_address', $ipAddress)
            ->count();
        if ($countRating > 0) {
            echo 'exist';
        } else {
            $data = [
                'rating_value' => $data['index'],
                'movie_id' => $data['movie_id'],
                'ip_address' => $ipAddress
            ];
            Rating::insert($data);
            echo 'done';
            toastr()->success('Đánh giá thành công', 'Chúc mừng');
        }
    }

    public function watchVideo(Request $request)
    {
        $data = $request->all();
        $getMovie = Movie::find($data['movie_id']);
        $getVideo = Episode::where('movie_id', $data['movie_id'])
            ->where('episode_id', $data['episode_id'])
            ->first();
        $htmlOutput['video_title'] = $getMovie->movie_title . '-tập ' . $getVideo->episode;
        $htmlOutput['video_link'] = $getVideo->episode_link;
        $htmlOutput['video_description'] = $getMovie->movie_description;
        echo json_encode($htmlOutput);
    }


}