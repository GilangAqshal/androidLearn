class Poli {
  const Poli({this.id, required this.namaPoli});

  factory Poli.fromJson(Map<String, dynamic> json) => Poli(
    id: json['id']?.toString(),
    namaPoli: json['nama_poli']?.toString() ?? '',
  );

  final String? id;
  final String namaPoli;

  Map<String, dynamic> toJson() => {'nama_poli': namaPoli};
}
