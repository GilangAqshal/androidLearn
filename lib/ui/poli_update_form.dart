import 'package:flutter/material.dart';

import '../helpers/api_client.dart';
import '../model/poli.dart';
import '../service/poli_service.dart';
import '../widget/pesan_error.dart';

class PoliUpdateForm extends StatefulWidget {
  const PoliUpdateForm({super.key, required this.poli});

  final Poli poli;

  @override
  State<PoliUpdateForm> createState() => _PoliUpdateFormState();
}

class _PoliUpdateFormState extends State<PoliUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _namaPoliCtrl = TextEditingController();
  late Future<Poli> _dataFuture;
  bool _menyimpan = false;

  @override
  void initState() {
    super.initState();
    _dataFuture = getData();
  }

  @override
  void dispose() {
    _namaPoliCtrl.dispose();
    super.dispose();
  }

  /// Mengambil data terbaru dari API lalu mengisikannya ke form.
  Future<Poli> getData() async {
    final Poli data = await PoliService().getById(widget.poli.id!);
    if (mounted) {
      _namaPoliCtrl.text = data.namaPoli;
    }
    return data;
  }

  void _muatUlang() {
    setState(() {
      _dataFuture = getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_menyimpan,
      child: Scaffold(
        appBar: AppBar(title: const Text('Ubah Poli')),
        body: FutureBuilder<Poli>(
          future: _dataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return PesanError(
                pesan: '${snapshot.error}',
                onCobaLagi: _muatUlang,
              );
            }

            return SingleChildScrollView(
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
            );
          },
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
      onPressed: _menyimpan ? null : _simpanPerubahan,
      child: Text(_menyimpan ? 'Menyimpan...' : 'Simpan Perubahan'),
    );
  }

  Future<void> _simpanPerubahan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _menyimpan = true;
    });

    try {
      final Poli poli = Poli(namaPoli: _namaPoliCtrl.text.trim());
      await PoliService().ubah(poli, widget.poli.id!);
      if (!mounted) return;
      Navigator.pop(context, true); // detail akan memuat ulang datanya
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
