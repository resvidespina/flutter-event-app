import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _showPassword = true;
  final Dio _dio = Dio();

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Processing Data'),
        backgroundColor: Colors.green.shade300,
      ));

      Map<String, dynamic> userData = {
        "name": nameController.text,
        "email": emailController.text,
        "password": passwordController.text,
      };

      dynamic res = await _apiClient(_dio).registerUser(userData);
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      if (res['ErrorCode'] == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Error: ${res['Message']}"),
          backgroundColor: Colors.red.shade300,
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            width: size.width * 0.9,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text(
                    "REGISTER",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 30),

                  _inputField(
                    controller: nameController,
                    label: "Username",
                    icon: Icons.person,
                    validator: Validator.validateName,
                  ),
                  const SizedBox(height: 16),

                  _inputField(
                    controller: emailController,
                    label: "Email",
                    icon: Icons.email,
                    validator: Validator.validateEmail,
                  ),
                  const SizedBox(height: 16),

                  _inputField(
                    controller: passwordController,
                    label: "Password",
                    icon: Icons.lock,
                    obscureText: _showPassword,
                    validator: Validator.validatePassword,
                    suffix: IconButton(
                      icon: Icon(
                        _showPassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.white70,
                      ),
                      onPressed: () => setState(() => _showPassword = !_showPassword),
                    ),
                  ),
                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleRegister,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        "Register",
                        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Sudah punya akun?", style: TextStyle(color: Colors.white70)),
                      TextButton(
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        ),
                        child: const Text("Login", style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String)? validator,
    bool obscureText = false,
    Widget? suffix,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) => validator != null ? validator(value ?? "") : null,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white),
        suffixIcon: suffix,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white24),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}

class Validator {
  static String? validateName(String value) =>
      value.length < 3 ? 'Username is too short.' : null;

  static String? validateEmail(String value) {
    final pattern = r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+';
    final regexp = RegExp(pattern);
    return !regexp.hasMatch(value) ? 'Please enter a valid email address.' : null;
  }

  static String? validatePassword(String value) =>
      value.length < 8 ? "Password minimal 8 karakter" : null;
}

class _apiClient {
  final Dio _dio;
  _apiClient(this._dio);

  Future<dynamic> registerUser(Map<String, dynamic> userData) async {
    try {
      final response = await _dio.post(
        'https://si-unpam.buildhouse.my.id/api/register',
        data: userData,
        options: Options(headers: {'Accept': 'application/json'}),
      );
      return response.data;
    } on DioException catch (e) {
      print("Error occurred: ${e.response?.data ?? e.message}");
      return {
        "ErrorCode": e.response?.statusCode ?? 500,
        "Message": e.response?.data['message'] ??
            (e.response?.statusCode == 422
                ? "Password terlalu pendek (minimal 8 karakter)"
                : "Terjadi kesalahan pada server")
      };
    }
  }
}
