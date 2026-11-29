import 'package:flutter/material.dart';

import '../helpers/api_client.dart';
import '../model/poli.dart';
import '../service/poli_service.dart';
import '../widget/pesan_error.dart';
import 'poli_update_form.dart';

class PoliDetail extends StatefulWidget {
  const PoliDetail({super.key, required this.poli});

  final Poli poli;

  @override
  State<PoliDetail> createState() => _PoliDetailState();
}

class _PoliDetailState extends State<PoliDetail> {
  late Stream<Poli> _dataStream;
  bool _menghapus = false;

  @override
  void initState() {
    super.initState();
    _dataStream = getData();
  }

  Stream<Poli> getData() async* {
    final Poli data = await PoliService().getById(widget.poli.id!);
    yield data;
  }

  void _muatUlang() {
    setState(() {
      _dataStream = getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_menghapus, // cegah tombol kembali saat sedang menghapus
      child: Scaffold(
        appBar: AppBar(title: const Text('Detail Poli')),
        body: StreamBuilder<Poli>(
          stream: _dataStream,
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

            final Poli? poli = snapshot.data;
            if (poli == null) {
              return const Center(child: Text('Data Tidak Ditemukan'));
            }

            return Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  'Nama Poli : ${poli.namaPoli}',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [_tombolUbah(poli), _tombolHapus(poli)],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tombolUbah(Poli poli) {
    return ElevatedButton(
      onPressed: _menghapus ? null : () => _bukaFormUbah(poli),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      child: const Text('Ubah'),
    );
  }

  Widget _tombolHapus(Poli poli) {
    return ElevatedButton(
      onPressed: _menghapus ? null : () => _konfirmasiHapus(poli),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      child: Text(_menghapus ? 'Menghapus...' : 'Hapus'),
    );
  }

  Future<void> _bukaFormUbah(Poli poli) async {
    final bool? berubah = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => PoliUpdateForm(poli: poli)),
    );
    if (berubah == true && mounted) _muatUlang();
  }

  Future<void> _konfirmasiHapus(Poli poli) async {
    final bool? yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: const Text('Yakin ingin menghapus data ini?'),
        actions: [
          // tombol ya
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('YA'),
          ),
          // tombol batal
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Tidak'),
          ),
        ],
      ),
    );

    if (yakin != true || !mounted) return;
    await _hapus(poli);
  }

  Future<void> _hapus(Poli poli) async {
    setState(() {
      _menghapus = true;
    });

    try {
      await PoliService().hapus(poli);
      if (!mounted) return;
      Navigator.pop(context); // kembali ke halaman Data Poli
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _menghapus = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.pesan)));
    }
  }
}
