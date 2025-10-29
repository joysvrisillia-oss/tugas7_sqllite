import 'package:flutter/material.dart';
import '../model/user.dart';
import '../services/user_service.dart';

class EditUser extends StatefulWidget {
  final User user;
  const EditUser({Key? key, required this.user}) : super(key: key);

  @override
  State<EditUser> createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {
  late TextEditingController _nameCtrl;
  late TextEditingController _teleponCtrl;
  late TextEditingController _deskripsiCtrl;
  final _formKey = GlobalKey<FormState>();
  final UserService _userService = UserService();

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user.name);
    _teleponCtrl = TextEditingController(text: widget.user.telepon);
    _deskripsiCtrl = TextEditingController(text: widget.user.deskripsi);
  }

  Future<void> _update() async {
    if (_formKey.currentState?.validate() ?? false) {
      final user = User(
        id: widget.user.id,
        name: _nameCtrl.text,
        telepon: _teleponCtrl.text,
        deskripsi: _deskripsiCtrl.text,
      );
      await _userService.updateUser(user);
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
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama', border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _teleponCtrl,
                decoration: const InputDecoration(labelText: 'Telepon', border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? 'Telepon tidak boleh kosong' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? 'Deskripsi tidak boleh kosong' : null,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    onPressed: _update,
                    child: const Text('Perbarui Detail', style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(width: 15),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.teal),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    onPressed: () {
                      _nameCtrl.clear();
                      _teleponCtrl.clear();
                      _deskripsiCtrl.clear();
                    },
                    child: const Text('Hapus Detail', style: TextStyle(color: Colors.teal)),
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
