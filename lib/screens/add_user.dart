import 'package:flutter/material.dart';
import '../model/user.dart';
import '../services/user_service.dart';

class AddUser extends StatefulWidget {
  const AddUser({Key? key}) : super(key: key);

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  final _nameCtrl = TextEditingController();
  final _teleponCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final UserService _userService = UserService();

  Future<void> _save() async {
    if (_formKey.currentState?.validate() ?? false) {
      var user = User(
        name: _nameCtrl.text.trim(),
        telepon: _teleponCtrl.text.trim(),
        deskripsi: _deskripsiCtrl.text.trim(),
      );
      await _userService.saveUser(user);
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD pada SQLite')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Masukkan User',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _teleponCtrl,
                decoration: const InputDecoration(labelText: 'Telepon', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  TextButton(
                    onPressed: _save,
                    child: const Text('Simpan Detail',
                        style: TextStyle(color: Colors.deepPurple, fontSize: 14)),
                  ),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () {
                      _nameCtrl.clear();
                      _teleponCtrl.clear();
                      _deskripsiCtrl.clear();
                    },
                    child: const Text('Clear',
                        style: TextStyle(color: Colors.deepPurple, fontSize: 14)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
