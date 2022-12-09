<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Genre extends Model
{
    use HasFactory;
    public $table = "genre";
    protected $primaryKey = 'genre_id';

    public function movie()
    {
        return $this->belongsTo(Movie::class, 'movie_id', 'genre_id');
    }
}
