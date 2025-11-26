<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Weather Search</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
            color: #333;
        }

        header {
            text-align: center;
            padding: 20px;
            background-color: #4285f4;
            color: #fff;
        }

        h1 {
            margin-bottom: 20px;
            font-size: 28px;
        }

        form {
            text-align: center;
            margin: 20px auto;
        }

        input[type="text"] {
            padding: 10px;
            font-size: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-right: 5px;
            width: 200px;
        }

        button {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #4285f4;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .weather-results {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        .weather-results h1 {
            color: #4285f4;
            font-size: 24px;
            margin-bottom: 10px;
        }

        .weather-results p {
            margin: 10px 0;
            font-size: 16px;
        }

        p.error-message {
            color: red;
            font-size: 16px;
        }
    </style>
</head>

<body>

    <header>
        <h1>Weather Search</h1>
    </header>

    <form action="{{ route('searchWeather') }}" method="GET">
        <a href="https://**controller.cmmage.app/**"></a>
        <input type="text" name="query" placeholder="Nhập vị trí điểm..." value="{{ old('query') }}">
        <button type="submit">Tra cứu</button>
    </form>
    <div class="weather-results">
        @if (isset($errorMessage))
            <p class="error-message">Không có kết quả</p>
        @elseif (isset($data))
            <h1>Kết quả thời tiết cho {{ $data['name'] }}</h1>
            <!-- Hiển thị thông tin thời tiết -->
            <p>Nhiệt độ: {{ $data['main']['temp'] }}°C</p>
            <p>Thời tiết: {{ $data['weather'][0]['description'] }}</p>
            <p>Độ ẩm: {{ $data['main']['humidity'] }}%</p>
            <p>Tốc độ gió: {{ $data['wind']['speed'] }} m/s</p>
            <p>Áp suất: {{ $data['main']['pressure'] }} hPa</p>
            <p>Tầm nhìn: {{ $data['visibility'] }} m</p>
            <p>Chỉ số UV: {{ $data['uv'] ?? 'N/A' }}</p>
            <p>Độ ẩm không khí: {{ $data['main']['humidity'] }}%</p>
            <p>Mây che phủ: {{ $data['clouds']['all'] }}%</p>
            <p>Thời gian cập nhật: {{ date('Y-m-d H:i:s', $data['dt']) }}</p>
        @endif

        <a href="{{ route('returnAPI') }}">Trả về API</a>
    </div>


</body>

</html>
