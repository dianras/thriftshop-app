import 'package:flutter/material.dart';

class ProductDetailPage extends StatefulWidget {
  // Tetap menggunakan Map atau bisa diganti dengan class Model Product nantinya
  final Map<String, dynamic> product; 
  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _isWishlisted = false;

  // Helper untuk parsing harga dari API (menangani jika bertipe String atau Int dari DB)
  String _formatPrice(dynamic price) {
    int parsedPrice = int.tryParse(price.toString()) ?? 0;
    if (parsedPrice >= 1000000) return 'Rp ${(parsedPrice / 1000000).toStringAsFixed(1)}jt';
    return 'Rp ${(parsedPrice / 1000).toStringAsFixed(0)}.000';
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(p),
              SliverToBoxAdapter(child: _buildContent(p)),
            ],
          ),
          _buildBottomBar(p),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(Map<String, dynamic> p) {
    // Mengambil foto produk pertama dari relasi product_images di Laravel (jika ada)
    // Sesuaikan key 'images' atau 'product_images' dengan hasil JSON API-mu
    String? imageUrl;
    if (p['images'] != null && (p['images'] as List).isNotEmpty) {
      imageUrl = p['images'][0]['image_path']; // Sesuaikan kolom di DB-mu
    }

    return SliverAppBar(
      expandedHeight: 300, // Agak ditinggikan karena untuk menampilkan foto produk asli
      pinned: true,
      backgroundColor: const Color(0xFFFFFDF9),
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF2D2D2D)),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () => setState(() => _isWishlisted = !_isWishlisted),
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Icon(
              _isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: const Color(0xFFFF6B6B),
              size: 20,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.share_outlined, color: Color(0xFF2D2D2D), size: 20),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: imageUrl != null
            ? Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              )
            : Container(
                color: Colors.grey.shade200,
                child: const Icon(Icons.image, size: 60, color: Colors.grey),
              ),
      ),
    );
  }

  Widget _buildContent(Map<String, dynamic> p) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  p['name'] ?? p['title'] ?? 'Tanpa Nama', // Menggunakan 'name' sesuai tabel products
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D)),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF3DE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  p['condition'] ?? 'Second', 
                  style: const TextStyle(fontSize: 11, color: Color(0xFF3B6D11), fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Text(
            _formatPrice(p['price']),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFFF6B6B)),
          ),
          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text(p['location'] ?? 'Indonesia', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              const SizedBox(width: 12),
              const Icon(Icons.access_time_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text('Baru saja', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
            ],
          ),
          const SizedBox(height: 16),

          Divider(color: Colors.grey.shade100),
          const SizedBox(height: 12),

          // Info Penjual / Seller (Menangani jika belum ada relasi seller dari API)
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFFFD93D),
                child: Text(
                  p['seller'] != null ? p['seller']['name'][0] : 'S',
                  style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF2D2D2D)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['seller'] != null ? p['seller']['name'] : 'Thrift Seller', 
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF2D2D2D))
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 12, color: Color(0xFFFFD93D)),
                        const SizedBox(width: 2),
                        Text('4.8 • Terpercaya', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                      ],
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFF6B6B),
                  side: const BorderSide(color: Color(0xFFFF6B6B)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Lihat profil', style: TextStyle(fontSize: 11)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Divider(color: Colors.grey.shade100),
          const SizedBox(height: 12),

          const Text('Deskripsi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D))),
          const SizedBox(height: 8),
          Text(
            p['description'] ?? p['desc'] ?? 'Tidak ada deskripsi produk.',
            style: TextStyle(fontSize: 13, color: Colors.grey[600], height: 1.6),
          ),
          const SizedBox(height: 16),

          Divider(color: Colors.grey.shade100),
          const SizedBox(height: 12),
          const Text('Detail produk', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D))),
          const SizedBox(height: 12),
          _infoRow('Kategori', p['category'] != null ? p['category']['name'] : 'Pakaian'),
          _infoRow('Kondisi', p['condition'] ?? 'Second'),
          _infoRow('Stok', (p['stock'] ?? 1).toString()),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500]))),
          Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF2D2D2D))),
        ],
      ),
    );
  }

  Widget _buildBottomBar(Map<String, dynamic> p) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline, size: 16),
                label: const Text('Chat'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFF6B6B),
                  side: const BorderSide(color: Color(0xFFFF6B6B)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B6B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  elevation: 0,
                ),
                child: const Text('Beli Sekarang', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}