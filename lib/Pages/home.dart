import 'package:flutter/material.dart';

class home extends StatelessWidget {
	const home({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
				title: const Text('Home'),
				actions: [
					IconButton(
						onPressed: () => Navigator.pushNamed(context, '/admin'),
						icon: const Icon(Icons.admin_panel_settings),
						tooltip: 'Ke halaman admin',
					),
				],
			),
			body: const Center(
				child: Text(
					'Selamat datang di halaman Home',
					style: TextStyle(fontSize: 18),
				),
			),
			floatingActionButton: FloatingActionButton(
				onPressed: () {},
				child: const Icon(Icons.add),
			),
		);
	}
}
