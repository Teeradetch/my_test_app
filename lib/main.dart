import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Test App',
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final emailFocus = FocusNode();
  final passFocus = FocusNode();

  String? errorText;

  static const validEmail = 'test@example.com';
  static const validPassword = '123456';

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    emailFocus.dispose();
    passFocus.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    if (emailCtrl.text.trim() == validEmail && passCtrl.text == validPassword) {
      setState(() => errorText = null);

      // ไปหน้า List และรอผลลัพธ์ตอนกลับมา (เช่นตอน logout)
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ListPage()),
      );

      // ถ้ากลับมาเพราะ logout ให้เคลียร์ฟอร์ม
      if (result == 'logout') {
        emailCtrl.clear();
        passCtrl.clear();
        setState(() => errorText = null);
      }
    } else {
      setState(() => errorText = 'Invalid email or password');
    }
  }

  InputDecoration deco(String label, String hint) => InputDecoration(
    labelText: label,
    hintText: hint,
    border: const OutlineInputBorder(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('login_screen'),
      appBar: AppBar(
        key: const Key('app_bar_login'),
        title: const Text('Login'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Semantics(
                  label: 'Email Input',
                  textField: true,
                  child: TextFormField(
                    key: const Key('email_field'),
                    controller: emailCtrl,
                    focusNode: emailFocus,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: deco('Email', 'Enter your email'),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Please enter email'
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  label: 'Password Input',
                  textField: true,
                  child: TextFormField(
                    key: const Key('password_field'),
                    controller: passCtrl,
                    focusNode: passFocus,
                    obscureText: true,
                    autofillHints: const [AutofillHints.password],
                    decoration: deco('Password', 'Enter your password'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Please enter password' : null,
                  ),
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
                Semantics(
                  label: 'Login Button',
                  button: true,
                  child: Tooltip(
                    message: 'Login',
                    child: ElevatedButton(
                      key: const Key('login_button'),
                      onPressed: _login,
                      child: const Text('Login'),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
  final items = List.generate(5, (i) => 'Item ${i + 1}');
  final ctrl = TextEditingController();

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  void add() {
    final t = ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() {
      items.add(t);
      ctrl.clear();
    });
  }

  void _logout() {
    // ส่งค่า 'logout' กลับไปให้ LoginPage รู้ว่ากลับมาเพราะ logout
    // และเคลียร์ stack ทั้งหมดกลับไปที่หน้า Login โดยตรง
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext c) => Scaffold(
    key: const Key('items_screen'),
    appBar: AppBar(
      key: const Key('app_bar_items'),
      title: const Text('Items'),
      actions: [
        Semantics(
          label: 'Logout Button',
          button: true,
          child: Tooltip(
            message: 'Logout',
            child: IconButton(
              key: const Key('logout_button'),
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            ),
          ),
        ),
      ],
    ),
    body: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              key: const Key('add_item_row'),
              children: [
                Expanded(
                  child: Semantics(
                    label: 'New Item Input',
                    textField: true,
                    child: TextFormField(
                      key: const Key('new_item_field'),
                      controller: ctrl,
                      decoration: const InputDecoration(
                        labelText: 'New item',
                        hintText: 'Enter new item',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Semantics(
                  label: 'Add Item Button',
                  button: true,
                  child: Tooltip(
                    message: 'Add Item',
                    child: ElevatedButton(
                      key: const Key('add_item_button'),
                      onPressed: add,
                      child: const Text('Add'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              key: const Key('items_list'),
              itemCount: items.length,
              itemBuilder: (c, i) => ListTile(
                key: Key('item_tile_$i'),
                title: Text(items[i]),
                trailing: Semantics(
                  label: 'Delete Item Button ${i + 1}',
                  button: true,
                  child: Tooltip(
                    message: 'Delete Item',
                    child: IconButton(
                      key: Key('delete_button_$i'),
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => setState(() => items.removeAt(i)),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
