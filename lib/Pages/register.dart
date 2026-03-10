import 'package:flutter/material.dart';

class Register extends StatefulWidget {
	const Register({super.key});

	@override
	State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
	final _formKey = GlobalKey<FormState>();
	final _nameController = TextEditingController();
	final _emailController = TextEditingController();
	final _passwordController = TextEditingController();
	final _confirmPasswordController = TextEditingController();
	bool _hidePassword = true;
	bool _hideConfirmPassword = true;

	@override
	void dispose() {
		_nameController.dispose();
		_emailController.dispose();
		_passwordController.dispose();
		_confirmPasswordController.dispose();
		super.dispose();
	}

	void _submit() {
		if (_formKey.currentState?.validate() ?? false) {
			// TODO: Implement registration logic with API
			// For now, navigate to login page after successful registration
			Navigator.pushReplacementNamed(context, '/login');
			
			// Show success message
			ScaffoldMessenger.of(context).showSnackBar(
				const SnackBar(
					content: Text('Registrasi berhasil! Silakan login.'),
					backgroundColor: Colors.green,
				),
			);
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Container(
				decoration: const BoxDecoration(
					gradient: LinearGradient(
						begin: Alignment.topCenter,
						end: Alignment.bottomCenter,
						colors: [
							Color(0xFF1976D2),
							Color(0xFF2196F3),
							Color(0xFF64B5F6),
						],
					),
				),
				child: SafeArea(
					child: Center(
						child: SingleChildScrollView(
							padding: const EdgeInsets.all(20),
							child: ConstrainedBox(
								constraints: const BoxConstraints(maxWidth: 420),
								child: Card(
									elevation: 8,
									shape: RoundedRectangleBorder(
										borderRadius: BorderRadius.circular(16),
									),
									child: Padding(
										padding: const EdgeInsets.all(28),
										child: Form(
											key: _formKey,
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
													Icon(
														Icons.person_add_alt_1,
														size: 72,
														color: Colors.blue[700],
													),
													const SizedBox(height: 16),
													const Text(
														'Buat Akun Baru',
														textAlign: TextAlign.center,
														style: TextStyle(
															fontSize: 28,
															fontWeight: FontWeight.bold,
															color: Color(0xFF1976D2),
														),
													),
													const SizedBox(height: 8),
													Text(
														'Daftar untuk membuat akun baru',
														textAlign: TextAlign.center,
														style: TextStyle(color: Colors.grey[600]),
													),
													const SizedBox(height: 24),
													TextFormField(
														controller: _nameController,
														keyboardType: TextInputType.name,
														textCapitalization: TextCapitalization.words,
														decoration: InputDecoration(
															labelText: 'Nama Lengkap',
															filled: true,
															fillColor: Colors.blue[50],
															border: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide.none,
															),
															enabledBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide(color: Colors.blue[100]!),
															),
															focusedBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
															),
															prefixIcon: Icon(Icons.person_outline, color: Colors.blue[700]),
														),
														validator: (value) {
															final text = value?.trim() ?? '';
															if (text.isEmpty) return 'Nama wajib diisi';
															if (text.length < 3) return 'Nama minimal 3 karakter';
															return null;
														},
													),
													const SizedBox(height: 16),
													TextFormField(
														controller: _emailController,
														keyboardType: TextInputType.emailAddress,
														decoration: InputDecoration(
															labelText: 'Email',
															filled: true,
															fillColor: Colors.blue[50],
															border: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide.none,
															),
															enabledBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide(color: Colors.blue[100]!),
															),
															focusedBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
															),
															prefixIcon: Icon(Icons.email_outlined, color: Colors.blue[700]),
														),
														validator: (value) {
															final text = value?.trim() ?? '';
															if (text.isEmpty) return 'Email wajib diisi';
															if (!text.contains('@')) return 'Format email tidak valid';
															final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
															if (!emailRegex.hasMatch(text)) return 'Format email tidak valid';
															return null;
														},
													),
													const SizedBox(height: 16),
													TextFormField(
														controller: _passwordController,
														obscureText: _hidePassword,
														decoration: InputDecoration(
															labelText: 'Password',
															filled: true,
															fillColor: Colors.blue[50],
															border: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide.none,
															),
															enabledBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide(color: Colors.blue[100]!),
															),
															focusedBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
															),
															prefixIcon: Icon(Icons.lock_outline, color: Colors.blue[700]),
															suffixIcon: IconButton(
																onPressed: () {
																	setState(() {
																		_hidePassword = !_hidePassword;
																	});
																},
																icon: Icon(
																	_hidePassword
																			? Icons.visibility_off_outlined
																			: Icons.visibility_outlined,
																	color: Colors.blue[700],
																),
															),
														),
														validator: (value) {
															final text = value ?? '';
															if (text.isEmpty) return 'Password wajib diisi';
															if (text.length < 6) return 'Password minimal 6 karakter';
															return null;
														},
													),
													const SizedBox(height: 16),
													TextFormField(
														controller: _confirmPasswordController,
														obscureText: _hideConfirmPassword,
														decoration: InputDecoration(
															labelText: 'Konfirmasi Password',
															filled: true,
															fillColor: Colors.blue[50],
															border: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide.none,
															),
															enabledBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: BorderSide(color: Colors.blue[100]!),
															),
															focusedBorder: OutlineInputBorder(
																borderRadius: BorderRadius.circular(12),
																borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
															),
															prefixIcon: Icon(Icons.lock_outline, color: Colors.blue[700]),
															suffixIcon: IconButton(
																onPressed: () {
																	setState(() {
																		_hideConfirmPassword = !_hideConfirmPassword;
																	});
																},
																icon: Icon(
																	_hideConfirmPassword
																			? Icons.visibility_off_outlined
																			: Icons.visibility_outlined,
																	color: Colors.blue[700],
																),
															),
														),
														validator: (value) {
															final text = value ?? '';
															if (text.isEmpty) return 'Konfirmasi password wajib diisi';
															if (text != _passwordController.text) {
																return 'Password tidak cocok';
															}
															return null;
														},
													),
													const SizedBox(height: 20),
													ElevatedButton(
														onPressed: _submit,
														style: ElevatedButton.styleFrom(
															backgroundColor: const Color(0xFF2196F3),
															foregroundColor: Colors.white,
															padding: const EdgeInsets.symmetric(vertical: 16),
															shape: RoundedRectangleBorder(
																borderRadius: BorderRadius.circular(12),
															),
														),
														child: const Text(
															'Daftar',
															style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
														),
													),
													const SizedBox(height: 16),
													Row(
														mainAxisAlignment: MainAxisAlignment.center,
														children: [
															const Text('Sudah punya akun? '),
															TextButton(
																onPressed: () {
																	Navigator.pushReplacementNamed(context, '/login');
																},
																child: const Text('Login di sini'),
															),
														],
													),
												],
											),
										),
									),
								),
							),
						),
					),
				),
			),
		);
	}
}
