import 'package:flutter/material.dart';
import 'package:izzamart/bloc/logout_bloc.dart';
import 'package:izzamart/bloc/barang_bloc.dart';
import 'package:izzamart/model/barang.dart';
import 'package:izzamart/ui/login_page.dart';
import 'package:izzamart/ui/barang_detail.dart';
import 'package:izzamart/ui/barang_form.dart';

class BarangPage extends StatefulWidget {
  const BarangPage({Key? key}) : super(key: key);

  @override
  _BarangPageState createState() => _BarangPageState();
}

class _BarangPageState extends State<BarangPage> {
  // Warna tema hijau elegan (konsisten dengan login & registrasi)
  final Color _primaryColor = const Color(0xFF10B981); // Emerald green
  final Color _primaryDarkColor = const Color(0xFF059669); // Darker emerald
  final Color _backgroundColor = const Color(0xFFF9FAFB); // Light gray background
  final Color _surfaceColor = Colors.white; // Card/Form surface
  final Color _textColor = const Color(0xFF374151); // Dark gray text
  final Color _hintColor = const Color(0xFF9CA3AF); // Gray hint text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        'Inventaris IzzaMart',
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
      centerTitle: true,
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: _surfaceColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: _primaryColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.shopping_bag_outlined,
                  size: 40,
                  color: Colors.white,
                ),
                const SizedBox(height: 12),
                Text(
                  'IzzaMart',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Inventory Management',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.inventory_outlined,
                color: _primaryColor,
              ),
            ),
            title: Text(
              'Inventaris',
              style: TextStyle(
                color: _textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 8),
          ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.logout_outlined,
                color: _primaryColor,
              ),
            ),
            title: Text(
              'Keluar',
              style: TextStyle(
                color: _textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            onTap: () async {
              await LogoutBloc.logout().then((value) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              });
            },
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(
              color: _hintColor.withOpacity(0.3),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'IzzaMart v1.0.0',
              style: TextStyle(
                color: _hintColor,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return FutureBuilder<List>(
      future: BarangBloc.getBarangs(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoading();
        }

        if (snapshot.hasError) {
          print(snapshot.error);
          return _buildError();
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return _buildEmpty();
        }

        return _buildBarangList(snapshot.data!);
      },
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: _primaryColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Memuat inventaris...',
            style: TextStyle(
              color: _hintColor,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: _hintColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Gagal memuat data',
            style: TextStyle(
              color: _textColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Silakan coba lagi',
            style: TextStyle(
              color: _hintColor,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 64,
            color: _hintColor,
          ),
          const SizedBox(height: 16),
          Text(
            'Inventaris Kosong',
            style: TextStyle(
              color: _textColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tambahkan barang pertama Anda',
            style: TextStyle(
              color: _hintColor,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarangList(List<dynamic> list) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return BarangCard(barang: list[index]);
      },
    );
  }

  FloatingActionButton _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BarangForm()),
        );
      },
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: const Icon(Icons.add, size: 28),
    );
  }
}

class BarangCard extends StatelessWidget {
  final Barang barang;
  
  final Color _primaryColor = const Color(0xFF10B981);
  final Color _primaryLightColor = const Color(0xFFA7F3D0);
  final Color _surfaceColor = Colors.white;
  final Color _textColor = const Color(0xFF374151);
  final Color _hintColor = const Color(0xFF9CA3AF);

  const BarangCard({Key? key, required this.barang}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BarangDetail(barang: barang),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: _surfaceColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Product Icon/Image placeholder
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: _primaryLightColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: _primaryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      barang.namaBarang ?? "-",
                      style: TextStyle(
                        color: _textColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Rp ${barang.harga.toString()}",
                      style: TextStyle(
                        color: _primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Stock Info
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStockColor(barang.jumlah ?? 0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Stok: ${barang.jumlah ?? 0}",
                  style: TextStyle(
                    color: _getStockTextColor(barang.jumlah ?? 0),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStockColor(int stock) {
    if (stock > 10) return const Color(0xFFD1FAE5); // Hijau muda
    if (stock > 0) return const Color(0xFFFEF3C7); // Kuning muda
    return const Color(0xFFFEE2E2); // Merah muda
  }

  Color _getStockTextColor(int stock) {
    if (stock > 10) return const Color(0xFF065F46); // Hijau tua
    if (stock > 0) return const Color(0xFF92400E); // Kuning tua
    return const Color(0xFF991B1B); // Merah tua
  }
}