<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\Movie;


class MovieCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'movie:cron';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Execute the console command.
     *
     * @return int
     */
    public function handle()
    {
        // Lấy phim có movie_id là 129
        $movie = Movie::find(129);

        if ($movie) {
            // Tăng giá trị movie_count_views lên 1
            $movie->movie_count_views = $movie->movie_count_views + 1;

            // Lưu thay đổi
            $movie->save();

            $this->info('Movie count views updated successfully.');
        } else {
            $this->error('Movie not found.');
        }

        return Command::SUCCESS;
    }
}
