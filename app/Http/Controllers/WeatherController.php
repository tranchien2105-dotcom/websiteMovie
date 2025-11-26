<?php

namespace App\Http\Controllers;

use App\Models\Movie;
use Illuminate\Http\Request;
use GuzzleHttp\Client;
use GuzzleHttp\Exception\RequestException;

class WeatherController extends Controller
{
    public function searchWeather(Request $request)
    {
        try {
            $data = null;
            $apiKey = '51c7cd6d96a6b18d82563105fe19652f'; // Thay YOUR_OPENWEATHERMAP_API_KEY bằng API key của bạn
            // Gọi API để lấy thông tin thời tiết
            $client = new Client();
            if ($request->input('query') == null) {
                $cityname = 'Ho Chi Minh';
            } else {
                $cityname = $request->input('query');
            }
            $response = $client->get("https://api.openweathermap.org/data/2.5/weather?q={$cityname}&appid={$apiKey}&units=metric&lang=vi");
            $data = json_decode($response->getBody(), true);
            return view('layouts.page.weather')->with('data', $data);
        } catch (RequestException $e) {
            // Xử lý lỗi khi gọi API
            $errorMessage = "Đã xảy ra lỗi khi gọi API: " . $e->getMessage();
            return view('layouts.page.weather')->with('errorMessage', $errorMessage);
        } catch (\Exception $e) {
            // Xử lý các lỗi khác (nếu có)
            $errorMessage = "Đã xảy ra lỗi: " . $e->getMessage();
            return view('layouts.page.weather')->with('errorMessage', $errorMessage);
        }
    }

    public function returnAPI(){
        try {
            // Perform some operations, fetch data, etc.
            $getData =Movie::all();

            $data = [
                'status' => 'success',
                'message' => 'Data retrieved successfully',
                'data' => $getData,
            ];

            return response()->json($data);
        } catch (\Exception $e) {
            $errorData = [
                'status' => 'error',
                'message' => 'Error retrieving data',
                'error' => $e->getMessage(),
            ];

            return response()->json($errorData, 500); // 500: Internal Server Error
        }
    }
}
