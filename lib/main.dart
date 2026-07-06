import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My Test App', home: const LoginPage());
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? errorText;

  // Hardcoded credentials for testing
  static const validEmail = 'test@example.com';
  static const validPassword = '123456';

  void _login() {
    if (emailCtrl.text.trim() == validEmail && passCtrl.text == validPassword) {
      setState(() => errorText = null);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ListPage()),
      );
    } else {
      setState(() => errorText = 'Invalid email or password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailCtrl,
              key: const Key('email_field'),
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: passCtrl,
              key: const Key('password_field'),
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            if (errorText != null) ...[
              const SizedBox(height: 12),
              Text(
                errorText!,
                key: const Key('error_text'),
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              key: const Key('login_button'),
              onPressed: _login,
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class ListPage extends StatefulWidget {
  const ListPage({super.key});
  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<String> items = List.generate(5, (i) => 'Item ${i + 1}');
  final TextEditingController newItemCtrl = TextEditingController();

  void _addItem() {
    final text = newItemCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      items.add(text);
      newItemCtrl.clear();
    });
  }

  void _deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: newItemCtrl,
                    key: const Key('new_item_field'),
                    decoration: const InputDecoration(
                      labelText: 'New item',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  key: const Key('add_item_button'),
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) => ListTile(
                key: Key('item_$i'),
                title: Text(items[i]),
                trailing: IconButton(
                  key: Key('delete_button_$i'),
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteItem(i),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
