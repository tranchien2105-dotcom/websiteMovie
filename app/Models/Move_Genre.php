<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Move_Genre extends Model
{
    use HasFactory;
    public $table = "movie_genre";
    public $timestamps = false;
}
