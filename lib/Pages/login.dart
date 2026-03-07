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
			appBar: AppBar(title: const Text('Login')),
			body: SafeArea(
				child: Center(
					child: SingleChildScrollView(
						padding: const EdgeInsets.all(20),
						child: ConstrainedBox(
							constraints: const BoxConstraints(maxWidth: 420),
							child: Form(
								key: _formKey,
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.stretch,
									children: [
										const Text(
											'Selamat Datang',
											textAlign: TextAlign.center,
											style: TextStyle(
												fontSize: 28,
												fontWeight: FontWeight.bold,
											),
										),
										const SizedBox(height: 8),
										const Text(
											'Masuk untuk melanjutkan ke aplikasi',
											textAlign: TextAlign.center,
										),
										const SizedBox(height: 24),
										TextFormField(
											controller: _emailController,
											keyboardType: TextInputType.emailAddress,
											decoration: const InputDecoration(
												labelText: 'Email',
												border: OutlineInputBorder(),
												prefixIcon: Icon(Icons.email_outlined),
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
												border: const OutlineInputBorder(),
												prefixIcon: const Icon(Icons.lock_outline),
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
										const SizedBox(height: 20),
										ElevatedButton(
											onPressed: _submit,
											style: ElevatedButton.styleFrom(
												padding: const EdgeInsets.symmetric(vertical: 14),
											),
											child: const Text('Masuk'),
										),
									],
								),
							),
						),
					),
				),
			),
		);
	}
}
