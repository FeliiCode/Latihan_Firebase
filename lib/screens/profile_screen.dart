import 'package:flutter/material.dart';
import 'package:login_firebase/api/api_service.dart';
import 'package:login_firebase/models/user_profile.dart';
 
/// Halaman ubah profil → PUT /api/me
/// Mengembalikan UserProfile terbaru lewat Navigator.pop jika berhasil disimpan.
class ProfileScreen extends StatefulWidget {
  final UserProfile profile;
 
  const ProfileScreen({super.key, required this.profile});
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.name);
  late final _nim = TextEditingController(text: widget.profile.nim);
  late final _prodi = TextEditingController(text: widget.profile.prodi);
  late final _angkatan =
      TextEditingController(text: widget.profile.angkatan?.toString());
  late final _phone = TextEditingController(text: widget.profile.phone);
 
  bool _saving = false;
  String? _error;
 
  /// Error per field dari server (422 / 409), contoh {"nim": "NIM sudah terdaftar"}
  Map<String, String> _serverErrors = {};
 
  Future<void> _save() async {
    // 1. Validasi di sisi aplikasi dulu (hemat request)
    if (!_formKey.currentState!.validate()) return;
 
    setState(() {
      _saving = true;
      _error = null;
      _serverErrors = {};
    });
    try {
      // 2. Kirim ke API
      final updated = await ApiService.updateProfile(
        name: _name.text.trim(),
        nim: _nim.text.trim(),
        prodi: _prodi.text.trim(),
        angkatan: int.tryParse(_angkatan.text.trim()),
        phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil tersimpan')),
      );
