<?php

namespace Database\Seeders;

use App\Models\Brand;
use Illuminate\Database\Seeder;

class BrandSeeder extends Seeder
{
    public function run(): void
    {
        $brands = [
            ['name' => 'Apple', 'slug' => 'apple', 'description' => 'Premium electronics brand', 'status' => 'active'],
            ['name' => 'Samsung', 'slug' => 'samsung', 'description' => 'Leading electronics manufacturer', 'status' => 'active'],
            ['name' => 'Sony', 'slug' => 'sony', 'description' => 'Japanese electronics giant', 'status' => 'active'],
            ['name' => 'LG', 'slug' => 'lg', 'description' => 'Consumer electronics and appliances', 'status' => 'active'],
            ['name' => 'Dell', 'slug' => 'dell', 'description' => 'Computer hardware company', 'status' => 'active'],
            ['name' => 'HP', 'slug' => 'hp', 'description' => 'Personal computing solutions', 'status' => 'active'],
            ['name' => 'Bose', 'slug' => 'bose', 'description' => 'Premium audio equipment', 'status' => 'active'],
            ['name' => 'Canon', 'slug' => 'canon', 'description' => 'Camera and imaging equipment', 'status' => 'active'],
        ];

        foreach ($brands as $brand) {
            Brand::create($brand);
        }
    }
}