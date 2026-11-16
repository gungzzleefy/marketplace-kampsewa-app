import 'package:project_camp_sewa/constants/api_endpoint.dart';

class KeranjangModel {
  final int? id;
  final int idToko;
  final String namaToko;
  final int idProduk;
  final String fotoProduk;
  final String namaProduk;
  final String variantWarna;
  final String variantUkuran;
  final int harga;
  final int qty;
  final int selected;

  KeranjangModel({
    this.id,
    required this.idToko,
    required this.namaToko,
    required this.idProduk,
    required this.fotoProduk,
    required this.namaProduk,
    required this.variantWarna,
    required this.variantUkuran,
    required this.harga,
    required this.qty,
    required this.selected,
  });

  bool get isSelected => selected == 1;
  int get subtotal => harga * qty;

  KeranjangModel copyWith({int? qty, int? selected}) => KeranjangModel(
        id: id,
        idToko: idToko,
        namaToko: namaToko,
        idProduk: idProduk,
        fotoProduk: fotoProduk,
        namaProduk: namaProduk,
        variantWarna: variantWarna,
        variantUkuran: variantUkuran,
        harga: harga,
        qty: qty ?? this.qty,
        selected: selected ?? this.selected,
      );

  static int? _parseNullableInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return num.tryParse(value.toString().trim())?.toInt();
  }

  static int _parseInt(dynamic value, {int fallback = 0}) {
    if (value == null) return fallback;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is bool) return value ? 1 : 0;
    return num.tryParse(value.toString().trim())?.toInt() ?? fallback;
  }

  static String _parseString(dynamic value, {String fallback = ''}) {
    if (value == null) return fallback;
    final str = value.toString();
    return str.isEmpty ? fallback : str;
  }

  factory KeranjangModel._fromRecord(
    Map<String, dynamic> json, {
    required String fotoProduk,
  }) =>
      KeranjangModel(
        id: _parseNullableInt(json['id']),
        idToko: _parseInt(json['id_toko']),
        namaToko: _parseString(
          json['nama_toko'],
          fallback: 'Toko Tidak Dikenal',
        ),
        idProduk: _parseInt(json['id_produk']),
        fotoProduk: fotoProduk,
        namaProduk: _parseString(json['nama_produk']),
        variantWarna: _parseString(json['variant_warna']),
        variantUkuran: _parseString(json['variant_ukuran']),
        harga: _parseInt(json['harga']),
        qty: _parseInt(json['qty'], fallback: 1),
        selected: _parseInt(json['selected']),
      );

  factory KeranjangModel.fromMap(Map<String, dynamic> json) =>
      KeranjangModel._fromRecord(
        json,
        fotoProduk: getImageUrl(
          json['foto_produk']?.toString(),
          fallbackAvatar: false,
        ),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'id_toko': idToko,
        'nama_toko': namaToko,
        'id_produk': idProduk,
        'foto_produk': fotoProduk,
        'nama_produk': namaProduk,
        'variant_warna': variantWarna,
        'variant_ukuran': variantUkuran,
        'harga': harga,
        'qty': qty,
        'selected': selected,
      };

  /// Dipakai untuk data dari SQLite: foto_produk tetap berupa nama file mentah.
  factory KeranjangModel.fromDb(Map<String, dynamic> json) =>
      KeranjangModel._fromRecord(
        json,
        fotoProduk: json['foto_produk']?.toString() ?? '',
      );
}
