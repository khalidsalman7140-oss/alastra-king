import 'package:flutter/material.dart';

class AdminLoginScreen extends StatefulWidget {
  static const routeName = '/admin-login';

  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _controller = TextEditingController();
  String _message = '';

  void _login() {
    if (_controller.text.trim() == 'khaildsalman714094812') {
      setState(() {
        _message = 'تم الدخول بنجاح كإدارة شاملة.';
      });
    } else {
      setState(() {
        _message = 'الرمز غير صحيح. حاول مرة أخرى.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('دخول الإدارة')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/IMG-20241204-WA0031.jpg'),
            ),
            const SizedBox(height: 16),
            const Text(
              'أدخل الرمز السري الموحد للدخول إلى لوحة التحكم',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'الرمز السري', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _login, child: const Text('دخول')),
            const SizedBox(height: 20),
            Text(_message, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
