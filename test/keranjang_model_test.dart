import 'package:flutter_test/flutter_test.dart';
import 'package:project_camp_sewa/constants/api_endpoint.dart';
import 'package:project_camp_sewa/models/keranjang_model.dart';

void main() {
  group('KeranjangModel Null & Type Safety Tests', () {
    test('fromDb parses complete valid SQLite row correctly', () {
      final row = {
        'id': 7,
        'id_toko': 12,
        'nama_toko': 'Basecamp Outdoor',
        'id_produk': 99,
        'foto_produk': 'tenda_dome.jpg',
        'nama_produk': 'Tenda Dome 4P',
        'variant_warna': 'Hijau',
        'variant_ukuran': 'L',
        'harga': 50000,
        'qty': 2,
        'selected': 1,
      };

      final model = KeranjangModel.fromDb(row);

      expect(model.id, 7);
      expect(model.idToko, 12);
      expect(model.namaToko, 'Basecamp Outdoor');
      expect(model.idProduk, 99);
      expect(model.fotoProduk, 'tenda_dome.jpg');
      expect(model.namaProduk, 'Tenda Dome 4P');
      expect(model.variantWarna, 'Hijau');
      expect(model.variantUkuran, 'L');
      expect(model.harga, 50000);
      expect(model.qty, 2);
      expect(model.selected, 1);
      expect(model.isSelected, isTrue);
      expect(model.subtotal, 100000);
    });

    test('fromDb handles null String and int fields without _TypeError', () {
      final row = <String, dynamic>{
        'id': null,
        'id_toko': null,
        'nama_toko': null,
        'id_produk': null,
        'foto_produk': null,
        'nama_produk': null,
        'variant_warna': null,
        'variant_ukuran': null,
        'harga': null,
        'qty': null,
        'selected': null,
      };

      final model = KeranjangModel.fromDb(row);

      expect(model.id, isNull);
      expect(model.idToko, 0);
      expect(model.namaToko, 'Toko Tidak Dikenal');
      expect(model.idProduk, 0);
      expect(model.fotoProduk, '');
      expect(model.namaProduk, '');
      expect(model.variantWarna, '');
      expect(model.variantUkuran, '');
      expect(model.harga, 0);
      expect(model.qty, 1);
      expect(model.selected, 0);
      expect(model.isSelected, isFalse);
    });

    test('fromMap handles null String and int fields without _TypeError', () {
      final map = <String, dynamic>{
        'id': null,
        'id_toko': null,
        'nama_toko': null,
        'id_produk': null,
        'foto_produk': null,
        'nama_produk': null,
        'variant_warna': null,
        'variant_ukuran': null,
        'harga': null,
        'qty': null,
        'selected': null,
      };

      final model = KeranjangModel.fromMap(map);

      expect(model.id, isNull);
      expect(model.idToko, 0);
      expect(model.namaToko, 'Toko Tidak Dikenal');
      expect(model.idProduk, 0);
      expect(model.fotoProduk, '');
      expect(model.namaProduk, '');
      expect(model.variantWarna, '');
      expect(model.variantUkuran, '');
      expect(model.harga, 0);
      expect(model.qty, 1);
      expect(model.selected, 0);
    });

    test('fromMap normalizes localhost image URL and coerces string/num values', () {
      final map = <String, dynamic>{
        'id': '15',
        'id_toko': '4',
        'nama_toko': '',
        'id_produk': 88.0,
        'foto_produk': 'http://localhost:8000/assets/image/customers/produk/tas.jpg',
        'nama_produk': 'Carrier 60L',
        'variant_warna': 'Hitam',
        'variant_ukuran': '60L',
        'harga': '75000',
        'qty': '3',
        'selected': true,
      };

      final model = KeranjangModel.fromMap(map);

      expect(model.id, 15);
      expect(model.idToko, 4);
      expect(model.namaToko, 'Toko Tidak Dikenal');
      expect(model.idProduk, 88);
      expect(
        model.fotoProduk,
        '${ApiEndpoints.baseUrl}/assets/image/customers/produk/tas.jpg',
      );
      expect(model.namaProduk, 'Carrier 60L');
      expect(model.harga, 75000);
      expect(model.qty, 3);
      expect(model.selected, 1);
      expect(model.subtotal, 225000);
    });

    test('copyWith and toMap preserve fields accurately', () {
      final original = KeranjangModel.fromDb({
        'id': 1,
        'id_toko': 2,
        'nama_toko': 'Toko A',
        'id_produk': 3,
        'foto_produk': 'a.jpg',
        'nama_produk': 'Matras',
        'variant_warna': 'Biru',
        'variant_ukuran': 'All Size',
        'harga': 10000,
        'qty': 1,
        'selected': 0,
      });

      final updated = original.copyWith(qty: 4, selected: 1);
      final map = updated.toMap();

      expect(updated.qty, 4);
      expect(updated.selected, 1);
      expect(updated.isSelected, isTrue);
      expect(updated.subtotal, 40000);
      expect(map['nama_toko'], 'Toko A');
      expect(map['qty'], 4);
      expect(map['selected'], 1);
    });
  });
}
