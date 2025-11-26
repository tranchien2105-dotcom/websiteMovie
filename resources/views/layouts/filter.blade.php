
<form action="{{route('findMovie')}}" method="GET" >
                        <div class="col-md-2">
                            <div class="form-group">
                                <select class="form-control" name="order" id="">
                                    <option value="" seleted>-- Sắp xếp -- </option>
                                    <option value="created_at">Ngày đăng</option>
                                    <option value="created_at">Năm sản xuất</option>
                                    <option value="movie_title">Tên phim</option>
                                    <option value="movie_count_views">Lượt xem</option>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-group">
                                <select class="form-control" name="genre" id="">
                                    <option value="">-- Thể loại -- </option>
                                    @foreach (getMenuTopSidebar('genre') as $genre)   
                                        <option {{ (isset($_GET['genre']) && $_GET['genre'] == $genre->genre_id) ? 'selected' : ''}} value="{{$genre->genre_id}}">{{$genre->genre_title}}</option>
                                    @endforeach
                                </select>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-group">
                                <select class="form-control" name="country" id="">
                                    <option value="" >-- Quốc gia -- </option>
                                    @foreach (getMenuTopSidebar('country') as $country)
                                        <option {{ (isset($_GET['country']) && $_GET['country'] == $country->country_id) ? 'selected' : ''}} value="{{$country->country_id}}">{{$country->country_title}}</option>
                                    @endforeach
                                </select>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-group">
                                @php
                                    if(isset($_GET['year'])){
                                        $year = $_GET['year'];
                                    } else{
                                        $year = null; 
                                    }
                                @endphp
                                {!! Form::selectYear('year', 2000, 2023, $year ,['class'=> 'select-year form-control','placeholder' => '-- Năm --',] ) !!}
                            </div>
                        </div>
                        <div class="col-md-1">
                           <input class="btn btn-primary" type="submit" value="Lọc phim">
                        </div>
                    </form>
             