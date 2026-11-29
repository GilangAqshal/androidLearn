import '../helpers/api_client.dart';
import '../model/poli.dart';

class PoliService {
  final ApiClient _api = ApiClient();

  Future<List<Poli>> listData() async {
    final response = await _api.get('poli');
    final Object? data = response.data;
    if (data is! List) {
      throw const ApiException('Format data dari server tidak sesuai.');
    }
    return data.map(_keObjek).toList();
  }

  Future<Poli> simpan(Poli poli) async {
    final response = await _api.post('poli', poli.toJson());
    return _keObjek(response.data);
  }

  Future<Poli> ubah(Poli poli, String id) async {
    final response = await _api.put('poli/$id', poli.toJson());
    return _keObjek(response.data);
  }

  Future<Poli> getById(String id) async {
    final response = await _api.get('poli/$id');
    return _keObjek(response.data);
  }

  Future<Poli> hapus(Poli poli) async {
    final response = await _api.delete('poli/${poli.id}');
    return _keObjek(response.data);
  }

  Poli _keObjek(Object? data) {
    if (data is! Map<String, dynamic>) {
      throw const ApiException('Format data dari server tidak sesuai.');
    }
    return Poli.fromJson(data);
  }
}
