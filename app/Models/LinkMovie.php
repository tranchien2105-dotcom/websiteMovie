<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class LinkMovie extends Model
{
    use HasFactory;
    public $table = "linkmovie";
    protected $primaryKey = 'linkmovie_id';
    public $timestamps = false;
    protected $fillable = ['linkmovie_title', 'linkmovie_description', 'linkmovie_status'];
}
