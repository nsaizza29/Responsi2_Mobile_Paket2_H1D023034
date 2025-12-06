import 'package:flutter/material.dart';
import 'package:izzamart/bloc/registrasi_bloc.dart';
import 'package:izzamart/widget/success_dialog.dart';
import 'package:izzamart/widget/warning_dialog.dart';
import 'package:izzamart/ui/login_page.dart'; 

class RegistrasiPage extends StatefulWidget {
  const RegistrasiPage({Key? key}) : super(key: key);

  @override
  _RegistrasiPageState createState() => _RegistrasiPageState();
}

class _RegistrasiPageState extends State<RegistrasiPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final _namaTextboxController = TextEditingController();
  final _emailTextboxController = TextEditingController();
  final _passwordTextboxController = TextEditingController();
  final _confirmPasswordTextboxController = TextEditingController();

  // Warna tema hijau elegan (sama dengan login page)
  final Color _primaryColor = const Color(0xFF10B981); // Emerald green
  final Color _primaryDarkColor = const Color(0xFF059669); // Darker emerald
  final Color _primaryLightColor = const Color(0xFFA7F3D0); // Light emerald
  final Color _backgroundColor = const Color(0xFFF9FAFB); // Light gray background
  final Color _surfaceColor = Colors.white; // Card/Form surface
  final Color _textColor = const Color(0xFF374151); // Dark gray text
  final Color _hintColor = const Color(0xFF9CA3AF); // Gray hint text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text("Registrasi"),
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 24),
                // Header
                _buildHeader(),
                const SizedBox(height: 32),
                // Form container
                _buildFormContainer(),
                const SizedBox(height: 24),
                // Already have account prompt
                _buildLoginPrompt(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: _primaryColor.withOpacity(0.3), width: 2),
          ),
          child: Icon(
            Icons.person_add_alt_1_outlined,
            size: 36,
            color: _primaryColor,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Buat Akun Baru',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Isi data berikut untuk mendaftar',
          style: TextStyle(
            fontSize: 15,
            color: _hintColor,
          ),
        ),
      ],
    );
  }

  Widget _buildFormContainer() {
    return Container(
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _namaTextField(),
            const SizedBox(height: 20),
            _emailTextField(),
            const SizedBox(height: 20),
            _passwordTextField(),
            const SizedBox(height: 20),
            _passwordKonfirmasiTextField(),
            const SizedBox(height: 28),
            _buttonRegistrasi(),
          ],
        ),
      ),
    );
  }

  Widget _namaTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nama Lengkap',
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
            controller: _namaTextboxController,
            keyboardType: TextInputType.text,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.person_outline,
                color: _hintColor,
              ),
              hintText: 'Masukkan nama lengkap',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama harus diisi';
              }
              if (value.length < 3) {
                return 'Nama minimal 3 karakter';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _emailTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Email',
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
            controller: _emailTextboxController,
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.email_outlined,
                color: _hintColor,
              ),
              hintText: 'nama@email.com',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email harus diisi';
              }
              Pattern pattern =
                  r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
              RegExp regex = RegExp(pattern.toString());
              if (!regex.hasMatch(value)) {
                return "Email tidak valid";
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _passwordTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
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
            controller: _passwordTextboxController,
            obscureText: _obscurePassword,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.lock_outline,
                color: _hintColor,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: _hintColor,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              hintText: 'Minimal 6 karakter',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password harus diisi';
              }
              if (value.length < 6) {
                return 'Password minimal 6 karakter';
              }
              return null;
            },
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '• Minimal 6 karakter',
          style: TextStyle(
            fontSize: 12,
            color: _hintColor,
          ),
        ),
      ],
    );
  }

  Widget _passwordKonfirmasiTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Konfirmasi Password',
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
            controller: _confirmPasswordTextboxController,
            obscureText: _obscureConfirmPassword,
            style: TextStyle(color: _textColor),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.lock_outline,
                color: _hintColor,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: _hintColor,
                ),
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
              ),
              hintText: 'Ulangi password',
              hintStyle: TextStyle(color: _hintColor),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Konfirmasi password harus diisi';
              }
              if (value != _passwordTextboxController.text) {
                return 'Password tidak sama';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buttonRegistrasi() {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate() && !_isLoading) {
          _submit();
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
        shadowColor: Colors.transparent,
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
              'Daftar Sekarang',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  Widget _buildLoginPrompt() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Sudah punya akun? ',
          style: TextStyle(
            color: _hintColor,
            fontSize: 15,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Text(
            'Masuk di sini',
            style: TextStyle(
              color: _primaryColor,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _submit() async {
  _formKey.currentState!.save();
  setState(() {
    _isLoading = true;
  });

  try {
    await RegistrasiBloc.registrasi(
      nama: _namaTextboxController.text,
      email: _emailTextboxController.text,
      password: _passwordTextboxController.text,
    );

    if (!mounted) return;
    
    setState(() {
      _isLoading = false;
    });

    // Tampilkan dialog sukses, tunggu sampai ditutup
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => SuccessDialog(
        description: "Registrasi berhasil, silahkan login",
        okClick: () {
          Navigator.of(context).pop(); // Tutup dialog
        },
      ),
    );

    // Kembali ke login page
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    }
  } catch (error) {
    if (!mounted) return;
    
    setState(() {
      _isLoading = false;
    });
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => const WarningDialog(
        description: "Registrasi gagal, silahkan coba lagi",
      ),
    );
  }
}
}