import 'package:flutter/material.dart';
import 'package:izzamart/helpers/user_info.dart';
import 'package:izzamart/ui/registrasi_page.dart';
import 'package:izzamart/ui/barang_page.dart';
import 'package:izzamart/bloc/login_bloc.dart';
import 'package:izzamart/widget/warning_dialog.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;

  final _emailTextboxController = TextEditingController();
  final _passwordTextboxController = TextEditingController();

  // Warna tema hijau elegan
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
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                const SizedBox(height: 40),
                // Header dengan logo/greeting
                _buildHeader(),
                const SizedBox(height: 48),
                // Form container dengan shadow
                _buildFormContainer(),
                const SizedBox(height: 32),
                // Register prompt
                _buildRegisterPrompt(),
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
        // Logo/Icon placeholder
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: _primaryColor.withOpacity(0.3), width: 2),
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            size: 40,
            color: _primaryColor,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Selamat Datang Kembali',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Silakan masuk ke akun Anda',
          style: TextStyle(
            fontSize: 16,
            color: _hintColor,
          ),
        ),
      ],
    );
  }

  Widget _buildFormContainer() {
    return Container(
      padding: const EdgeInsets.all(32),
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
            Text(
              'Masuk Akun',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            const SizedBox(height: 28),
            _emailTextField(),
            const SizedBox(height: 20),
            _passwordTextField(),
            const SizedBox(height: 28),
            _buttonLogin(),
          ],
        ),
      ),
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
              if (!value.contains('@')) {
                return 'Email tidak valid';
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
              hintText: 'Masukkan password',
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
      ],
    );
  }

  Widget _buttonLogin() {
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
              'Masuk',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  Widget _buildRegisterPrompt() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Belum punya akun? ',
          style: TextStyle(
            color: _hintColor,
            fontSize: 15,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RegistrasiPage()),
            );
          },
          child: Text(
            'Daftar sekarang',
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

  void _submit() {
    setState(() => _isLoading = true);

    LoginBloc.login(
      email: _emailTextboxController.text,
      password: _passwordTextboxController.text,
    ).then((value) async {
      if (!mounted) return;

      if (value.code == 200) {
        await UserInfo().setToken(value.token.toString());
        await UserInfo().setUserID(value.userID ?? 0);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BarangPage()),
        );
      } else {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const WarningDialog(
            description: "Login gagal, silahkan coba lagi",
          ),
        );
      }
    }).catchError((error) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const WarningDialog(
          description: "Login gagal, silahkan coba lagi",
        ),
      );
    }).whenComplete(() {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    });
  }
}