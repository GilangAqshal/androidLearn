import 'package:flutter/material.dart';

import '../model/pegawai.dart';
import 'pegawai_detail.dart';

class PegawaiForm extends StatefulWidget {
  const PegawaiForm({Key? key}) : super(key: key);

  @override
  _PegawaiFormState createState() => _PegawaiFormState();
}

class _PegawaiFormState extends State<PegawaiForm> {
  final _formKey = GlobalKey<FormState>();
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Pegawai")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _fieldNip(),
              _fieldNama(),
              _fieldTanggalLahir(),
              _fieldNomorTelepon(),
              _fieldEmail(),
              _fieldPassword(),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  _fieldNip() => TextField(
    controller: _nipCtrl,
    decoration: const InputDecoration(labelText: "NIP"),
  );
  _fieldNama() => TextField(
    controller: _namaCtrl,
    decoration: const InputDecoration(labelText: "Nama"),
  );
  _fieldTanggalLahir() => TextField(
    controller: _tanggalLahirCtrl,
    decoration: const InputDecoration(labelText: "Tanggal Lahir"),
  );
  _fieldNomorTelepon() => TextField(
    controller: _nomorTeleponCtrl,
    decoration: const InputDecoration(labelText: "Nomor Telepon"),
  );
  _fieldEmail() => TextField(
    controller: _emailCtrl,
    decoration: const InputDecoration(labelText: "Email"),
  );
  _fieldPassword() => TextField(
    controller: _passwordCtrl,
    decoration: const InputDecoration(labelText: "Password"),
    obscureText: true,
  );

  _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        Pegawai pegawai = Pegawai(
          nip: _nipCtrl.text,
          nama: _namaCtrl.text,
          tanggalLahir: _tanggalLahirCtrl.text,
          nomorTelepon: _nomorTeleponCtrl.text,
          email: _emailCtrl.text,
          password: _passwordCtrl.text,
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => PegawaiDetail(pegawai: pegawai),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }
}
