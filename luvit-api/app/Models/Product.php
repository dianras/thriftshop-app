<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    // Menegaskan nama tabel di database kamu
    protected $table = 'products';

    
    // Daftarkan kolom apa saja yang boleh diisi (sesuaikan dengan migration-mu)
    protected $fillable = [
        'seller_id',
        'category_id',
        'title',
        'description',
        'price',
        'condition',
        'status',
        'location',
        'views',
    ];
}