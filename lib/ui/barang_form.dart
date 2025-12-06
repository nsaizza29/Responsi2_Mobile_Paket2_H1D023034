import 'package:flutter/material.dart';
import 'package:izzamart/model/barang.dart';
import 'package:izzamart/bloc/barang_bloc.dart';
import 'package:izzamart/ui/barang_page.dart';
import 'package:izzamart/widget/warning_dialog.dart';

// ignore: must_be_immutable
class BarangForm extends StatefulWidget {
  Barang? barang;

  BarangForm({Key? key, this.barang}) : super(key: key);

  @override
  _BarangFormState createState() => _BarangFormState();
}

class _BarangFormState extends State<BarangForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Warna tema hijau
  final Color _primaryColor = const Color(0xFF10B981); // Emerald green
  final Color _primaryDarkColor = const Color(0xFF059669); // Darker emerald
  final Color _backgroundColor = const Color(0xFFF9FAFB); // Light gray background
  final Color _surfaceColor = Colors.white; // Card/Form surface
  final Color _textColor = const Color(0xFF374151); // Dark gray text
  final Color _hintColor = const Color(0xFF9CA3AF); // Gray hint text

  String judul = "Tambah Barang";
  String tombolSubmit = "Simpan";

  // controller
  final _namaBarangController = TextEditingController();
  final _hargaController = TextEditingController();
  final _jumlahController = TextEditingController();
  final _tanggalMasukController = TextEditingController();
  final _tanggalKadaluwarsaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _setupUpdate();
  }

  void _setupUpdate() {
    if (widget.barang != null) {
      judul = "Edit Barang";
      tombolSubmit = "Update";

      _namaBarangController.text = widget.barang!.namaBarang ?? "";
      _hargaController.text = widget.barang!.harga.toString();
      _jumlahController.text = widget.barang!.jumlah.toString();
      _tanggalMasukController.text = widget.barang!.tanggalMasuk ?? "";
      _tanggalKadaluwarsaController.text =
          widget.barang!.tanggalKadaluwarsa ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center, // Diubah ke center
                  children: [
                    // Form Header
                    _buildFormHeader(),
                    const SizedBox(height: 32),
                    // Form Container
                    _buildFormContainer(),
                    const SizedBox(height: 24),
                    // Submit Button
                    _buttonSubmit(),
                  ],
                ),
              ),
            ),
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
      title: Text(
        judul,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildFormHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _primaryColor.withOpacity(0.3), width: 2),
          ),
          child: Icon(
            widget.barang != null ? Icons.edit_outlined : Icons.add_circle_outlined,
            size: 32,
            color: _primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          judul,
          style: TextStyle(
            color: _textColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          widget.barang != null
              ? "Edit detail barang yang ada"
              : "Tambahkan barang baru ke inventaris",
          style: TextStyle(
            color: _hintColor,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildFormContainer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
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
        crossAxisAlignment: CrossAxisAlignment.start, // Tetap start untuk input fields
        children: [
          _namaBarangField(),
          const SizedBox(height: 20),
          _hargaField(),
          const SizedBox(height: 20),
          _jumlahField(),
          const SizedBox(height: 20),
          _tanggalMasukField(),
          const SizedBox(height: 20),
          _tanggalKadaluwarsaField(),
        ],
      ),
    );
  }

  // ===== FIELD =====

  Widget _namaBarangField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nama Barang',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hintColor.withOpacity(0.3)),
          ),
          child: TextFormField(
            controller: _namaBarangController,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.shopping_bag_outlined,
                color: _hintColor,
              ),
              hintText: 'Masukkan nama barang',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Nama barang harus diisi";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _hargaField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Harga',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hintColor.withOpacity(0.3)),
          ),
          child: TextFormField(
            controller: _hargaController,
            keyboardType: TextInputType.number,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.attach_money_outlined,
                color: _hintColor,
              ),
              hintText: 'Masukkan harga',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Harga harus diisi";
              }
              if (int.tryParse(value) == null) {
                return "Harga harus berupa angka";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _jumlahField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jumlah Stok',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hintColor.withOpacity(0.3)),
          ),
          child: TextFormField(
            controller: _jumlahController,
            keyboardType: TextInputType.number,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.inventory_outlined,
                color: _hintColor,
              ),
              hintText: 'Masukkan jumlah stok',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Jumlah harus diisi";
              }
              if (int.tryParse(value) == null) {
                return "Jumlah harus berupa angka";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _tanggalMasukField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tanggal Masuk',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hintColor.withOpacity(0.3)),
          ),
          child: TextFormField(
            controller: _tanggalMasukController,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.date_range_outlined,
                color: _hintColor,
              ),
              hintText: 'Masukkan tanggal',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Tanggal masuk harus diisi";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _tanggalKadaluwarsaField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tanggal Kedaluwarsa',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hintColor.withOpacity(0.3)),
          ),
          child: TextFormField(
            controller: _tanggalKadaluwarsaController,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.calendar_today_outlined,
                color: _hintColor,
              ),
              hintText: 'Masukkan tanggal (opsional)',
              hintStyle: TextStyle(color: _hintColor),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft, // Tetap left aligned untuk keterangan
          child: Text(
            '• Kosongkan jika barang tidak memiliki tanggal kedaluwarsa',
            style: TextStyle(
              fontSize: 12,
              color: _hintColor,
            ),
          ),
        ),
      ],
    );
  }

  // ===== SUBMIT BUTTON =====

  Widget _buttonSubmit() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate() && !_isLoading) {
            if (widget.barang != null) {
              _update();
            } else {
              _simpan();
            }
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ).copyWith(
          backgroundColor: MaterialStateProperty.resolveWith<Color>(
            (Set<MaterialState> states) {
              if (states.contains(MaterialState.pressed)) {
                return _primaryDarkColor;
              }
              return _primaryColor;
            },
          ),
        ),
        child: _isLoading
            ? SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                tombolSubmit,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  // ===== SIMPAN =====

  void _simpan() async {
    setState(() => _isLoading = true);

    try {
      Barang newBarang = Barang(
        namaBarang: _namaBarangController.text,
        harga: int.parse(_hargaController.text),
        jumlah: int.parse(_jumlahController.text),
        tanggalMasuk: _tanggalMasukController.text,
        tanggalKadaluwarsa: _tanggalKadaluwarsaController.text.isEmpty 
            ? null 
            : _tanggalKadaluwarsaController.text,
      );

      await BarangBloc.addBarang(barang: newBarang);
      
      if (!mounted) return;
      
      // Tampilkan snackbar sukses
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: _primaryColor,
          content: const Text('Barang berhasil ditambahkan'),
          duration: const Duration(seconds: 2),
        ),
      );
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BarangPage()),
      );
    } catch (error) {
      if (!mounted) return;
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const WarningDialog(
          description: "Gagal menyimpan data",
        ),
      );
      setState(() => _isLoading = false);
    }
  }

  // ===== UBAH =====

  void _update() async {
    setState(() => _isLoading = true);

    try {
      Barang updateBarang = Barang(
        id: widget.barang!.id,
        namaBarang: _namaBarangController.text,
        harga: int.parse(_hargaController.text),
        jumlah: int.parse(_jumlahController.text),
        tanggalMasuk: _tanggalMasukController.text,
        tanggalKadaluwarsa: _tanggalKadaluwarsaController.text.isEmpty 
            ? null 
            : _tanggalKadaluwarsaController.text,
      );

      await BarangBloc.updateBarang(barang: updateBarang);
      
      if (!mounted) return;
      
      // Tampilkan snackbar sukses
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: _primaryColor,
          content: const Text('Barang berhasil diperbarui'),
          duration: const Duration(seconds: 2),
        ),
      );
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BarangPage()),
      );
    } catch (error) {
      if (!mounted) return;
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const WarningDialog(
          description: "Gagal mengubah data",
        ),
      );
      setState(() => _isLoading = false);
    }
  }
}