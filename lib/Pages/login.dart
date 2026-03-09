import 'package:flutter/material.dart';

class login extends StatefulWidget {
	const login({super.key});

	@override
	State<login> createState() => _loginState();
}

class _loginState extends State<login> {
	final _formKey = GlobalKey<FormState>();
	final _emailController = TextEditingController();
	final _passwordController = TextEditingController();
	bool _hidePassword = true;

	@override
	void dispose() {
		_emailController.dispose();
		_passwordController.dispose();
		super.dispose();
	}

	void _submit() {
		if (_formKey.currentState?.validate() ?? false) {
			Navigator.pushReplacementNamed(context, '/home');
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
							Color(0xFF1976D2), // Blue 700
							Color(0xFF2196F3), // Blue 500
							Color(0xFF64B5F6), // Blue 300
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
										padding: const EdgeInsets.all(32),
										child: Form(
											key: _formKey,
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.stretch,
												children: [
													Icon(
														Icons.account_circle,
														size: 80,
														color: Colors.blue[700],
													),
													const SizedBox(height: 20),
													const Text(
														'Selamat Datang',
														textAlign: TextAlign.center,
														style: TextStyle(
															fontSize: 28,
															fontWeight: FontWeight.bold,
															color: Color(0xFF1976D2),
														),
													),
													const SizedBox(height: 8),
													Text(
														'Masuk untuk melanjutkan ke aplikasi',
														textAlign: TextAlign.center,
														style: TextStyle(
															fontSize: 14,
															color: Colors.grey[600],
														),
													),
													const SizedBox(height: 32),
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
															if (text.length < 6) return 'Minimal 6 karakter';
															return null;
														},
													),
													const SizedBox(height: 24),
													ElevatedButton(
														onPressed: _submit,
														style: ElevatedButton.styleFrom(
															backgroundColor: const Color(0xFF2196F3),
															foregroundColor: Colors.white,
															padding: const EdgeInsets.symmetric(vertical: 16),
															shape: RoundedRectangleBorder(
																borderRadius: BorderRadius.circular(12),
															),
															elevation: 2,
														),
														child: const Text(
															'Masuk',
															style: TextStyle(
																fontSize: 16,
																fontWeight: FontWeight.bold,
															),
														),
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
