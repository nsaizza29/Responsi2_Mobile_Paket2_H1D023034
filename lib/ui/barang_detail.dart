import 'package:flutter/material.dart';
import 'package:izzamart/bloc/barang_bloc.dart';
import 'package:izzamart/model/barang.dart';
import 'package:izzamart/ui/barang_form.dart';
import 'package:izzamart/ui/barang_page.dart';
import 'package:izzamart/widget/warning_dialog.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class BarangDetail extends StatefulWidget {
  Barang? barang;

  BarangDetail({Key? key, this.barang}) : super(key: key);

  @override
  _BarangDetailState createState() => _BarangDetailState();
}

class _BarangDetailState extends State<BarangDetail> {
  // Warna tema hijau elegan (konsisten dengan halaman lain)
  final Color _primaryColor = const Color(0xFF10B981); // Emerald green
  final Color _primaryDarkColor = const Color(0xFF059669); // Darker emerald
  final Color _backgroundColor = const Color(0xFFF9FAFB); // Light gray background
  final Color _surfaceColor = Colors.white; // Card/Form surface
  final Color _textColor = const Color(0xFF374151); // Dark gray text
  final Color _hintColor = const Color(0xFF9CA3AF); // Gray hint text

  @override
  Widget build(BuildContext context) {
    final data = widget.barang;
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: _buildAppBar(),
      body: data == null
          ? _buildEmptyState()
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Header Card (di tengah)
                    Center(child: _buildProductHeader(data, currencyFormat)),
                    const SizedBox(height: 24),
                    // Product Details Card (di tengah)
                    Center(child: _buildDetailsCard(data, currencyFormat)),
                    const SizedBox(height: 32),
                    
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 60), 
                      child: _tombolEditHapus(),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white,
      elevation: 2,
      title: const Text(
        'Detail Barang',
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildEmptyState() {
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
            'Data tidak ditemukan',
            style: TextStyle(
              color: _textColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Barang mungkin telah dihapus',
            style: TextStyle(
              color: _hintColor,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Kembali ke Inventaris'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductHeader(Barang data, NumberFormat currencyFormat) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9, 
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Product Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: _primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _primaryColor.withOpacity(0.3), width: 2),
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 40,
              color: _primaryColor,
            ),
          ),
          const SizedBox(height: 20),
          // Product Name
          Text(
            data.namaBarang ?? "-",
            style: TextStyle(
              color: _textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          // Price
          Text(
            currencyFormat.format(data.harga ?? 0),
            style: TextStyle(
              color: _primaryColor,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          // Stock Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: _getStockColor(data.jumlah ?? 0),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 18,
                  color: _getStockTextColor(data.jumlah ?? 0),
                ),
                const SizedBox(width: 8),
                Text(
                  'Stok: ${data.jumlah ?? 0}',
                  style: TextStyle(
                    color: _getStockTextColor(data.jumlah ?? 0),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(Barang data, NumberFormat currencyFormat) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9, 
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informasi Barang IzzaMart',
            style: TextStyle(
              color: _textColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          _buildDetailRow(
            icon: Icons.attach_money_outlined,
            label: 'Harga Satuan',
            value: currencyFormat.format(data.harga ?? 0),
            color: _primaryColor,
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            icon: Icons.inventory_outlined,
            label: 'Jumlah Stok',
            value: '${data.jumlah ?? 0} unit',
            color: _getStockTextColor(data.jumlah ?? 0),
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            icon: Icons.date_range_outlined,
            label: 'Tanggal Masuk',
            value: data.tanggalMasuk ?? '-',
            color: _hintColor,
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            icon: Icons.calendar_today_outlined,
            label: 'Tanggal Kedaluwarsa',
            value: data.tanggalKadaluwarsa?.isNotEmpty == true 
                ? data.tanggalKadaluwarsa! 
                : 'Tidak ada',
            color: _hintColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: _hintColor,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  color: _textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tombolEditHapus() {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () {
            if (widget.barang != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BarangForm(barang: widget.barang!),
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(double.infinity, 50), // Lebar penuh
          ),
          icon: const Icon(Icons.edit_outlined, size: 20),
          label: const Text(
            'Edit Barang',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: confirmHapus,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF3F4F6),
            foregroundColor: const Color(0xFF6B7280),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: _hintColor.withOpacity(0.3)),
            ),
            minimumSize: const Size(double.infinity, 50), // Lebar penuh
          ),
          icon: const Icon(Icons.delete_outline, size: 20),
          label: const Text(
            'Hapus Barang',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  void confirmHapus() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Warning Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.warning_amber_outlined,
                  color: Color(0xFF92400E),
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              
              // Title
              Text(
                'Hapus Barang',
                style: TextStyle(
                  color: _textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              
              // Description
              Text(
                'Apakah Anda yakin ingin menghapus barang ini?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _hintColor,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tindakan ini tidak dapat dibatalkan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _hintColor,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 24),
              
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(color: _hintColor.withOpacity(0.3)),
                      ),
                      child: Text(
                        'Batal',
                        style: TextStyle(
                          color: _hintColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Tutup dialog
                        _deleteBarang();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDC2626),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Hapus',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _deleteBarang() async {
    try {
      await BarangBloc.deleteBarang(
        id: int.parse(widget.barang!.id!),
      );
      
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: _primaryColor,
          content: const Text('Barang berhasil dihapus'),
          duration: const Duration(seconds: 2),
        ),
      );
      
      // Kembali ke halaman barang
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const BarangPage()),
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => WarningDialog(
          description: "Gagal menghapus data",
        ),
      );
    }
  }

  Color _getStockColor(int stock) {
    if (stock > 10) return const Color(0xFFD1FAE5);
    if (stock > 0) return const Color(0xFFFEF3C7);
    return const Color(0xFFFEE2E2);
  }

  Color _getStockTextColor(int stock) {
    if (stock > 10) return const Color(0xFF065F46);
    if (stock > 0) return const Color(0xFF92400E);
    return const Color(0xFF991B1B);
  }
}