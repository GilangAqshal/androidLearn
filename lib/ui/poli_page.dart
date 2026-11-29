import 'package:flutter/material.dart';

import '../model/poli.dart';
import '../service/poli_service.dart';
import '../widget/pesan_error.dart';
import '../widget/sidebar.dart';
import 'poli_detail.dart';
import 'poli_form.dart';
import 'poli_item.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  // Stream disimpan di state agar API tidak dipanggil ulang setiap build().
  late Stream<List<Poli>> _listStream;

  @override
  void initState() {
    super.initState();
    _listStream = getList();
  }

  Stream<List<Poli>> getList() async* {
    final List<Poli> data = await PoliService().listData();
    yield data;
  }

  void _muatUlang() {
    setState(() {
      _listStream = getList();
    });
  }

  Future<void> _bukaDetail(Poli poli) async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => PoliDetail(poli: poli)),
    );
    // Data mungkin sudah diubah/dihapus, jadi ambil ulang dari API.
    if (mounted) _muatUlang();
  }

  Future<void> _tambahPoli() async {
    final Poli? poliBaru = await Navigator.push<Poli>(
      context,
      MaterialPageRoute(builder: (context) => const PoliForm()),
    );
    if (poliBaru != null && mounted) {
      await _bukaDetail(poliBaru);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text('Data Poli'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Tambah Poli',
            onPressed: _tambahPoli,
          ),
        ],
      ),
      body: StreamBuilder<List<Poli>>(
        stream: _listStream,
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

          final List<Poli> data = snapshot.data ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('Data Kosong'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final Poli poli = data[index];
              return PoliItem(poli: poli, onTap: () => _bukaDetail(poli));
            },
          );
        },
      ),
    );
  }
}
