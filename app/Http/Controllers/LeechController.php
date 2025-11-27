<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Country;
use App\Models\Episode;
use App\Models\Genre;
use App\Models\LinkMovie;
use App\Models\Movie;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Http;

class LeechController extends Controller
{
    public function leechMovie()
    {
        $response = Http::get("https://ophim1.com/v1/api/danh-sach/phim-bo-dang-chieu?limit=500")->json();
        $pathImage = 'https://img.ophim.live/uploads/movies/';
        return view('admin.leech.list', [
            'response' => $response,
            'pathImage' => $pathImage,
        ]);
    }

    public function detailMovie($slug)
    {
        $response = Http::get("https://ophim1.com/phim/$slug")->json();
        $getMovie[] = $response['movie'];
        return view('admin.leech.detail', [
            'movies' => $getMovie,
        ]);
    }

    public function episodeMovie($slug)
    {
        $response = Http::get("https://ophim1.com/phim/$slug")->json();
        return view('admin.leech.episode', [
            'response' => $response,
        ]);

    }

    public function addBySlug()
    {
        return view('admin.movie.createbyslug');
    }
    public function storeBySlug(Request $request)
    {
        $getMovie = Movie::where('movie_slug', $request->slug)->first();
        if ($getMovie) {
            toastr()->warning('Đã có phim không thể thêm', 'Thất bại', ['timeOut' => 5000]);
            return redirect()->route('movie.index');
        }
        $response = Http::get("https://ophim1.com/phim/" . $request->slug)->json();
        if (empty($response['movie'])) {
            toastr()->warning('Không thấy trong OPhim', 'Thất bại', ['timeOut' => 5000]);
            return redirect()->back();
        }
        $getMovie[] = $response['movie'];
        $movie = new Movie();
        foreach ($getMovie as $data) {
            $movie->movie_title = $data['name'];
            $movie->movie_en = $data['origin_name'];
            $movie->movie_description = $data['content'];
            $movie->movie_resolution = 0;
            $movie->movie_subtitle = 0;
            $movie->sotap = $data['episode_total'];
            $movie->movie_tags = $data['name'] . ',' . $data['slug'];
            $movie->movie_slug = $data['slug'];
            $movie->movie_trailer = $data['trailer_url'];
            $movie->movie_hot = 1;
            $movie->movie_status = 1;
            $category = Category::orderBy('category_id', 'DESC')->first();
            $movie->category_id = $category->category_id;
            $movie->movie_about = 'phimle';
            $country = Country::orderBy('country_id', 'DESC')->first();
            $movie->country_id = $country->country_id;
            $movie->movie_time = $data['time'];
            $movie->created_at = Carbon::now('Asia/Ho_Chi_Minh');
            $movie->updated_at = Carbon::now('Asia/Ho_Chi_Minh');
            $movie->movie_image = $data['thumb_url'];
            $genre = Genre::orderBy('genre_id', 'DESC')->first();
            $movie->genre_id = $genre->genre_id;
            $movie->movie_year = $data['year'];
            $movie->movie_count_views = rand(100, 99999);
            $movie->save();
            $getMovie = Movie::where('movie_id', $movie->movie_id)->update(['movie_position' => $movie->movie_id]);
            $movie->movie_genre()->attach($genre);
        }
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('movie.index');
    }

    public function storeLeechEpisode(Request $request, $slug)
    {
        $getMovie = Movie::where('movie_slug', $slug)->first();
        $checkEpisodeMovie = Episode::where('movie_id', $getMovie->movie_id)->get();
        if (empty($getMovie)) {
            toastr()->warning('Chưa có phim', 'Thất bại', ['timeOut' => 5000]);
            return redirect()->route('movie.index');
        }
        $response = Http::get("https://ophim1.com/phim/$slug")->json();
        if (empty($response['movie'])) {
            toastr()->warning('Không thấy trong OPhim', 'Thất bại', ['timeOut' => 5000]);
            return redirect()->route('movie.index');
        }
        if (!empty($checkEpisodeMovie)) {
            Episode::where('movie_id', $getMovie->movie_id)->delete();
        }
        foreach ($response['episodes'] as $res) {
            foreach ($res['server_data'] as $keyData => $resData) {
                $episode = new Episode();
                $episode->movie_id = $getMovie->movie_id;
                $episode->episode_link = "<iframe width='560' height='315' src='" . $resData['link_embed'] . " ' title='YouTube video player' frameborder='0' allow='accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share' allowfullscreen></iframe>";
                $episode->episode = $resData['name'];
                if ($keyData == 0) {
                    $linkMovie = LinkMovie::orderBy('linkmovie_id', 'DESC')->first();
                    $episode->server = $linkMovie->linkmovie_id;
                } else {
                    $linkMovie = LinkMovie::orderBy('linkmovie_id', 'ASC')->first();
                    $episode->server = $linkMovie->linkmovie_id;
                }
                $episode->created_at = Carbon::now('Asia/Ho_Chi_Minh');
                $episode->updated_at = Carbon::now('Asia/Ho_Chi_Minh');
                $episode->save();
            }
        }
        toastr()->success('Thực hiện thành công', 'Thành công', ['timeOut' => 5000]);
        return redirect()->route('movie.index');
    }

    public function detailLeechMovieModal(Request $request)
    {
        $slug = $request->slug;
        $resp = Http::get('https://ophim1.com/phim/' . $slug)->json();
        $resp_array[] = $resp['movie'];
        $output['content_title'] = '<h3 style="text-align: center;text-transform: uppercase;">' . $resp['movie']['name'] . '</h3>';

        $output['content_detail'] = '
            <div class="row">
                <div class="col-md-5"><img src="' . $resp['movie']['thumb_url'] . '" width="100%"></div>
                <div class="col-md-7">
                    <h5><b>Tên phim: </b>' . $resp['movie']['name'] . '</h5>
                    <p><b>Tên tiếng anh: ' . $resp['movie']['origin_name'] . '</b></p>
                    <p><b>Trạng thái: </b> ' . $resp['movie']['episode_current'] . '</p>
                    <p><b>Số tập: </b> ' . $resp['movie']['episode_total'] . '</p>
                    <p><b>Thời lượng: </b>' . $resp['movie']['time'] . '</p>
                    <p><b>Năm phát hành: </b>' . $resp['movie']['year'] . '</p>
                    <p><b>Chất lượng: </b>' . $resp['movie']['quality'] . '</p>
                    <p><b>Ngôn ngữ: </b>' . $resp['movie']['lang'] . '</p>';
        foreach ($resp['movie']['director'] as $dir) {
            $output['content_detail'] .= 'Đạo diễn: <span class="badge badge-pill badge-info">' . $dir . '</span><br>';
        }
        $output['content_detail'] .= '<b>Thể loại :</b>';

        foreach ($resp['movie']['category'] as $cate) {
            $output['content_detail'] .= '
                        <p><span class="badge badge-pill badge-info">' . $cate['name'] . '</span></p>';
        }
        $output['content_detail'] .= '<b>Diễn viên :</b>';
        foreach ($resp['movie']['actor'] as $act) {
            $output['content_detail'] .= '
                        <p><span class="badge badge-pill badge-info">' . $act . '</span></p>';
        }
        $output['content_detail'] .= '<b>Quốc gia :</b>';
        foreach ($resp['movie']['country'] as $country) {
            $output['content_detail'] .= '
                        <p><span class="badge badge-pill badge-info">' . $country['name'] . '</span></p>';
        }
        $output['content_detail'] .= '

                </div>
            </div>
        ';

        echo json_encode($output);
    }

    public function addLeechMovieModal(Request $request)
    {
        $slug = $request->slug;
        $resp = Http::get('https://ophim1.com/phim/' . $slug)->json();
        $resp_array[] = $resp['movie'];
        $output['content_title_episode'] = '<h3 style="text-align: center;text-transform: uppercase;">' . $resp['movie']['name'] . '</h3>';
        $output['content_detail_episode'] = '
            <div class="row">
                <div class="col-md-6">
                Phụ đề';

        foreach ($resp['episodes'] as $key => $res) {
            foreach ($res['server_data'] as $key => $server1) {
                $output['content_detail_episode'] .= '<p> Tập: ' . $server1['name'] . '</p>
                        <p><input type="text" class="form-control" value="' . $server1['link_embed'] . '"></p>
                        <button style="margin-top:5px;" class="btn btn-default btn-sm">Thêm tập</button>
                        ';
            }
            $output['content_detail_episode'] .= '</div>';
            $output['content_detail_episode'] .= '<div class="col-md-6">Thuyết minh';

            foreach ($res['server_data'] as $key => $server2) {
                $output['content_detail_episode'] .= '<p> Tập: ' . $server2['name'] . '</p>
                        <p><input type="text" class="form-control" value="' . $server1['link_embed'] . '"></p>
                        <button style="margin-top:5px;" class="btn btn-default btn-sm">Thêm tập</button>';
            }
            $output['content_detail_episode'] .= '</div>';
        }
        ;
        echo json_encode($output);
    }

    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request, $slug)
    {
        $response = Http::get("https://ophim1.com/phim/$slug")->json();
        $getMovie[] = $response['movie'];
        $movie = new Movie();
        foreach ($getMovie as $data) {
            $movie->movie_title = $data['name'];
            $movie->movie_en = $data['origin_name'];
            $movie->movie_description = $data['content'];
            $movie->movie_resolution = 0;
            $movie->movie_subtitle = 0;
            $movie->sotap = $data['episode_total'];
            $movie->movie_tags = $data['name'] . ',' . $data['slug'];
            $movie->movie_slug = $data['slug'];
            $movie->movie_trailer = $data['trailer_url'];
            $movie->movie_hot = 1;
            $movie->movie_status = 1;
            $category = Category::orderBy('category_id', 'DESC')->first();
            $movie->category_id = $category->category_id;
            $movie->movie_about = 'phimle';
            $country = Country::orderBy('country_id', 'DESC')->first();
            $movie->country_id = $country->country_id;
            $movie->movie_time = $data['time'];
            $movie->created_at = Carbon::now('Asia/Ho_Chi_Minh');
            $movie->updated_at = Carbon::now('Asia/Ho_Chi_Minh');
            $movie->movie_image = $data['thumb_url'];
            $genre = Genre::orderBy('genre_id', 'DESC')->first();
            $movie->genre_id = $genre->genre_id;
            $movie->movie_year = $data['year'];
            $movie->movie_count_views = rand(100, 99999);
            $movie->save();
            $getMovie = Movie::where('movie_id', $movie->movie_id)->update(['movie_position' => $movie->movie_id]);
            $movie->movie_genre()->attach($genre);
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
        //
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
        //
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        //
    }
}