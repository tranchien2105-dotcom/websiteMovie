<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Movie;

class Category extends Model
{
    use HasFactory;
    public $table = "category";
    protected $primaryKey = 'category_id';

    public function movie()
    {
        // 
        return $this->hasMany(Movie::class, 'category_id','category_id');
    }
}
