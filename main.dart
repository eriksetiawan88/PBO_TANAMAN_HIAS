import 'dart:io';

abstract class Tanaman {
  int _id;
  String _nama;
  double _harga;
  Tanaman(this._id, this._nama, this._harga);
  int get id => _id;
  String get nama => _nama;
  double get harga => _harga;
}

mixin PaketPupuk {
  double _hargaPaket = 0;
  double hitungPaket(double hargaTanaman, double hargaPupuk) => hargaTanaman + hargaPupuk;
  double get hargaPaket => _hargaPaket;
  set hargaPaket(double val) => _hargaPaket = val;
}

class TanamanIndoor extends Tanaman with PaketPupuk {
  String _jenisPot;
  TanamanIndoor(int id, String nama, double harga, this._jenisPot) : super(id, nama, harga);
  String get jenisPot => _jenisPot;
}

class TanamanOutdoor extends Tanaman {
  String _sinarMatahari;
  TanamanOutdoor(int id, String nama, double harga, this._sinarMatahari) : super(id, nama, harga);
  String get sinarMatahari => _sinarMatahari;
}

void main() {
  List<Tanaman> katalog = [];
  int nomor = 1;
  while (true) {
    print('\n-- Flora Shop --\n(1) Tambah (2) Lihat (3) Hapus');
    stdout.write('Pilih: ');
    switch (stdin.readLineSync()) {
      case '1':
        stdout.write('Jenis (1. Indoor / 2. Outdoor): ');
        var j = stdin.readLineSync();
        stdout.write('Nama Tanaman: '); var nama = stdin.readLineSync() ?? '';
        stdout.write('Harga: '); var harga = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
        if (j == '1') {
          stdout.write('Pot (1. Keramik / 2. Plastik): ');
          var p = stdin.readLineSync();
          String pot = p == '1' ? 'Keramik' : (p == '2' ? 'Plastik' : '');
          var ti = TanamanIndoor(nomor, nama, harga, pot);
          stdout.write('Tambah paket pupuk? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            stdout.write('Harga pupuk: ');
            double hp = double.tryParse(stdin.readLineSync() ?? '0') ?? 0;
            if (hp > 0) ti.hargaPaket = ti.hitungPaket(harga, hp);
          }
          katalog.add(ti);
        } else if (j == '2') {
          stdout.write('Kebutuhan Sinar: '); var sinar = stdin.readLineSync() ?? '';
          katalog.add(TanamanOutdoor(nomor, nama, harga, sinar));
        }
        nomor++;
        print('Tanaman berhasil ditambahkan');
        break;
      case '2':
        if (katalog.isEmpty) { print('Katalog masih kosong'); break; }
        for (int i = 0; i < katalog.length; i++) {
          var item = katalog[i];
          if (item is TanamanIndoor) {
            String pkt = item.hargaPaket > 0 ? 'Paket Pupuk: ${item.hargaPaket}' : 'Tanpa Pupuk';
            print('${i + 1}. id: ${item.id} | ${item.nama} | ${item.harga} | ${item.jenisPot} | $pkt');
          } else if (item is TanamanOutdoor) {
            print('${i + 1}. id: ${item.id} | ${item.nama} | ${item.harga} | ${item.sinarMatahari}');
          }
        }
        break;
      case '3':
        if (katalog.isEmpty) { print('Katalog masih kosong'); break; }
        for (var item in katalog) { print('id: ${item.id} | ${item.nama}'); }
        stdout.write('Masukkan ID hapus: ');
        int idHapus = int.tryParse(stdin.readLineSync() ?? '-1') ?? -1;
        int idx = katalog.indexWhere((e) => e.id == idHapus);
        if (idx == -1) { print('Tanaman tidak ada dalam list'); }
        else {
          stdout.write('Apakah Anda yakin hapus ${katalog[idx].nama}? (ya/tidak): ');
          if (stdin.readLineSync()?.toLowerCase() == 'ya') {
            katalog.removeAt(idx);
            print('Tanaman berhasil dihapus');
          } else { print('Tanaman tidak jadi dihapus'); }
        }
        break;
    }
  }
}