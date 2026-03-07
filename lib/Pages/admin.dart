import 'package:flutter/material.dart';

class admin extends StatelessWidget {
	const admin({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
				title: const Text('Admin'),
			),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: const [
						Text(
							'Dashboard Admin',
							style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
						),
						SizedBox(height: 12),
						Text('Kelola data dan pengaturan aplikasi di sini.'),
					],
				),
			),
		);
	}
}
