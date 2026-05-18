<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Product;

class ProductController extends Controller
{
        public function index()
    {
        // 1. Ambil data produk menggunakan Product::get() seperti di modul kamu
        $prods = Product::get();

        // 2. Kondisi jika diakses dari API (Flutter)
        if (request()->segment(1) == 'api') {
            return response()->json([
                'error' => false,
                'list' => $prods, // Modul kamu pakai key 'list'
            ]);
        }

        // 3. Kondisi bawaan untuk halaman Web Laravel
        return view('view_product', [
            'title' => 'Daftar Produk',
            'data' => $prods,
        ]);
    }
}
