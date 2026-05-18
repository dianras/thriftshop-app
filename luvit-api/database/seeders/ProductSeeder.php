<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Buat data user contoh (sebagai Seller) jika belum ada
        $sellerId = DB::table('users')->insertGetId([
            'name' => 'Rita Thrift Shop',
            'email' => 'rita@thrift.com',
            'password' => bcrypt('password123'),
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // 2. Buat data kategori contoh jika belum ada
        $categoryId = DB::table('categories')->insertGetId([
            'name' => 'Outerwear',
            'slug' => 'outerwear',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        // 3. Masukkan data produk dengan menghubungkan seller_id dan category_id di atas
        DB::table('products')->insert([
            'seller_id' => $sellerId,
            'category_id' => $categoryId,
            'title' => 'Jaket Vintage Bomber',
            'description' => 'Kondisi 9/10, warna masih pekat, karet-karet aman gann.',
            'price' => 150000.00,
            'condition' => 'good', // sesuai pilihan enum kamu: new, like_new, good, fair
            'status' => 'available', // sesuai pilihan enum kamu: available, sold, reserved
            'location' => 'Bandung',
            'views' => 0,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }
}