import 'package:flutter/material.dart';
import 'package:luvit/pages/product_detail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final _searchController = TextEditingController();
  int _selectedCategory = 0;

  final List<Map<String, dynamic>> _categories = [
    {'label': 'Semua', 'icon': Icons.apps_rounded},
    {'label': 'Fashion', 'icon': Icons.checkroom_outlined},
    {'label': 'Elektronik', 'icon': Icons.devices_outlined},
    {'label': 'Tas', 'icon': Icons.backpack_outlined},
    {'label': 'Sepatu', 'icon': Icons.roller_skating_outlined},
    {'label': 'Buku', 'icon': Icons.menu_book_outlined},
  ];

  final List<Map<String, dynamic>> _products = [
    {'id': 1, 'title': 'Kemeja flanel vintage', 'price': 45000, 'condition': 'Like new', 'location': 'Bandung', 'category': 'Fashion', 'color': Color(0xFFFF6B6B), 'icon': Icons.checkroom_outlined, 'seller': 'Rita', 'rating': 4.9, 'sold': 23, 'desc': 'Kemeja flanel vintage kondisi like new, dipakai 2x aja. Size L fitting M-L. Warna maroon. Bahan tebal nyaman dipakai.'},
    {'id': 2, 'title': 'iPhone 12 mulus', 'price': 3200000, 'condition': 'Good', 'location': 'Jakarta', 'category': 'Elektronik', 'color': Color(0xFF8B7ED8), 'icon': Icons.phone_iphone_outlined, 'seller': 'Budi', 'rating': 4.8, 'sold': 15, 'desc': 'iPhone 12 128GB warna black. Mulus, no minus. Lengkap dengan dus original. Baterai 89%.'},
    {'id': 3, 'title': 'Tas ransel canvas', 'price': 120000, 'condition': 'Like new', 'location': 'Jogja', 'category': 'Tas', 'color': Color(0xFF4ECDC4), 'icon': Icons.backpack_outlined, 'seller': 'Sari', 'rating': 5.0, 'sold': 8, 'desc': 'Tas ransel canvas brand lokal, kondisi like new. Kapasitas 20L, cocok buat harian atau travel ringan.'},
    {'id': 4, 'title': 'Headphone Sony', 'price': 280000, 'condition': 'Fair', 'location': 'Surabaya', 'category': 'Elektronik', 'color': Color(0xFFFFD93D), 'icon': Icons.headphones_outlined, 'seller': 'Andi', 'rating': 4.7, 'sold': 31, 'desc': 'Sony WH-1000XM3 kondisi fair, ada bekas pemakaian di bando tapi fungsi normal. ANC masih mantap.'},
    {'id': 5, 'title': 'Sepatu Converse ORI', 'price': 200000, 'condition': 'Good', 'location': 'Bandung', 'category': 'Sepatu', 'color': Color(0xFFFF8B94), 'icon': Icons.roller_skating_outlined, 'seller': 'Dina', 'rating': 4.6, 'sold': 12, 'desc': 'Converse Chuck Taylor All Star original size 40. Kondisi good, masih layak pakai. Warna putih cream.'},
    {'id': 6, 'title': 'Novel Dilan 1990', 'price': 25000, 'condition': 'Good', 'location': 'Bandung', 'category': 'Buku', 'color': Color(0xFF6BCB77), 'icon': Icons.menu_book_outlined, 'seller': 'Mega', 'rating': 4.9, 'sold': 44, 'desc': 'Novel Dilan 1990 karya Pidi Baiq. Kondisi good, cover sedikit lecek tapi isi masih bagus semua.'},
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_selectedCategory == 0) return _products;
    final cat = _categories[_selectedCategory]['label'];
    return _products.where((p) => p['category'] == cat).toList();
  }

  String _formatPrice(int price) {
    if (price >= 1000000) return 'Rp ${(price / 1000000).toStringAsFixed(1)}jt';
    return 'Rp ${(price / 1000).toStringAsFixed(0)}rb';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildSearchBar(),
            _buildCategories(),
            _buildSectionTitle(),
            Expanded(child: _buildProductGrid()),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFFF6B6B),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Text(
            'luvit',
            style: TextStyle(
              color: Color(0xFFFF6B6B),
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFF2D2D2D)),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF2D2D2D)),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Cari barang preloved...',
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: Color(0xFFFF6B6B)),
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 56,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedCategory == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFF6B6B) : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    _categories[index]['icon'],
                    size: 14,
                    color: isSelected ? Colors.white : Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _categories[index]['label'],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[600],
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Produk terbaru',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF2D2D2D)),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Lihat semua', style: TextStyle(color: Color(0xFFFF6B6B), fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final products = _filteredProducts;
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 48, color: Colors.grey[300]),
            const SizedBox(height: 8),
            Text('Belum ada produk di kategori ini', style: TextStyle(color: Colors.grey[400])),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) => _buildProductCard(products[index]),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar produk
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: (product['color'] as Color).withOpacity(0.15),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(product['icon'], size: 48, color: product['color']),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(Icons.favorite_border, size: 16, color: Color(0xFFFF6B6B)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Info produk
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['title'],
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF2D2D2D)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatPrice(product['price']),
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFFFF6B6B)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF3DE),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product['condition'],
                          style: const TextStyle(fontSize: 9, color: Color(0xFF3B6D11), fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.location_on_outlined, size: 10, color: Colors.grey[400]),
                      Expanded(
                        child: Text(
                          product['location'],
                          style: TextStyle(fontSize: 10, color: Colors.grey[400]),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 8,
      child: SizedBox(
        height: 56,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home_outlined, Icons.home_rounded, 'Home', 0),
            _navItem(Icons.search_outlined, Icons.search_rounded, 'Cari', 1),
            const SizedBox(width: 40),
            _navItem(Icons.favorite_outline, Icons.favorite_rounded, 'Wishlist', 3),
            _navItem(Icons.person_outline, Icons.person_rounded, 'Profil', 4),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, IconData activeIcon, String label, int index) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(isActive ? activeIcon : icon, color: isActive ? const Color(0xFFFF6B6B) : Colors.grey, size: 22),
          Text(label, style: TextStyle(fontSize: 10, color: isActive ? const Color(0xFFFF6B6B) : Colors.grey)),
        ],
      ),
    );
  }
}