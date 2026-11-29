import 'package:flutter/material.dart';

import '../helpers/api_client.dart';
import '../model/poli.dart';
import '../service/poli_service.dart';

class PoliForm extends StatefulWidget {
  const PoliForm({super.key});

  @override
  State<PoliForm> createState() => _PoliFormState();
}

class _PoliFormState extends State<PoliForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaPoliCtrl = TextEditingController();
  bool _menyimpan = false;

  @override
  void dispose() {
    _namaPoliCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_menyimpan, // cegah tombol kembali saat sedang menyimpan
      child: Scaffold(
        appBar: AppBar(title: const Text('Tambah Poli')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _fieldNamaPoli(),
                const SizedBox(height: 20),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldNamaPoli() {
    return TextFormField(
      controller: _namaPoliCtrl,
      decoration: const InputDecoration(labelText: 'Nama Poli'),
      validator: (value) => value == null || value.trim().isEmpty
          ? 'Nama Poli wajib diisi'
          : null,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: _menyimpan ? null : _simpan,
      child: Text(_menyimpan ? 'Menyimpan...' : 'Simpan'),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _menyimpan = true;
    });

    try {
      final Poli poli = Poli(namaPoli: _namaPoliCtrl.text.trim());
      final Poli tersimpan = await PoliService().simpan(poli);
      if (!mounted) return;
      // Kembali ke PoliPage, yang lalu membuka detail data yang baru.
      Navigator.pop(context, tersimpan);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _menyimpan = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.pesan)));
    }
  }
}
