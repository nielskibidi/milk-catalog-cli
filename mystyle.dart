import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

List<Produk> katalog = [];
int nomor = 1;

void main() {
  while (true) {
    tampilMenu();
    stdout.write('Pilih Menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahProduk();
        break;
      case '2':
        lihatProduk();
        break;
      case '3':
        hapusProduk();
        break;
      default:
        print('Pilihan tidak valid, silakan coba lagi.');
    }
  }
}

void tampilMenu() {
  print('==========================');
  print('--Supermarket Apa Adanya--');
  print('==========================');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('==========================');
}

void tambahProduk() {
  print('-- Tambah Produk --');
  print('==========================');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  print('==========================');
  stdout.write('Pilih Produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    stdout.write('Nama Produk Susu Steril : ');
    String nama = (stdin.readLineSync() ?? '').trim();
    stdout.write('Harga Produk Susu Steril : ');
    double? harga = double.tryParse(stdin.readLineSync() ?? '');

    if (nama.isEmpty || harga == null) {
      print('Data tidak valid. Nama harus diisi, harga harus angka.');
      return;
    }

    stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
    String? inputKemasan = stdin.readLineSync();
    String kemasan = '';
    if (inputKemasan == '1') {
      kemasan = 'Kaca';
    } else if (inputKemasan == '2') {
      kemasan = 'Kaleng';
    }

    stdout.write('Apakah ada Diskon (ya/tidak) : ');
    String diskon = (stdin.readLineSync() ?? '').trim().toLowerCase();
    int persen = 0;
    if (diskon == 'ya') {
      stdout.write('Berapa persen diskon ? (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    var susuSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Harga diskon dihitung dari mixin Diskon
    if (persen > 0) {
      susuSteril.sethargadiskon = susuSteril.hargaDiskon(persen, harga);
    }

    katalog.add(susuSteril);
  } else if (jenis == '2') {
    stdout.write('Nama Produk Susu UHT : ');
    String nama = (stdin.readLineSync() ?? '').trim();
    stdout.write('Harga Produk Susu UHT : ');
    double? harga = double.tryParse(stdin.readLineSync() ?? '');

    if (nama.isEmpty || harga == null) {
      print('Data tidak valid. Nama harus diisi, harga harus angka.');
      return;
    }

    stdout.write('Rasa Produk Susu UHT: ');
    String rasa = (stdin.readLineSync() ?? '').trim();

    var susuUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susuUht);
  } else {
    print('Pilihan tidak valid, silakan coba lagi.');
    return;
  }

  nomor++;
  print('Produk berhasil ditambahkan');
}

void lihatProduk() {
  print('-- Lihat Produk --');
  print('==========================');

  if (katalog.isEmpty) {
    print('Katalog masih kosong');
  } else {
    for (int i = 0; i < katalog.length; i++) {
      Produk produk = katalog[i];

      // Cek tipe produk untuk menampilkan data sesuai jenisnya
      if (produk is Produksususteril) {
        String hargaDiskon = 'Tidak ada Diskon';
        if (produk.gethargadiskon > 0) {
          hargaDiskon = '${produk.gethargadiskon}';
        }
        print(
            '${i + 1}. id : ${produk.getid} | ${produk.getnama} | ${produk.getharga} | ${produk.getkemasan} | $hargaDiskon');
      } else if (produk is Produksusuuht) {
        print(
            '${i + 1}. id : ${produk.getid} | ${produk.getnama} | ${produk.getharga} | ${produk.getrasa}');
      }
    }
  }
}

void hapusProduk() {
  lihatProduk();

  if (katalog.isEmpty) {
    return;
  }

  stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  // Cari produk berdasarkan id, bukan berdasarkan indeks
  int posisi = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      posisi = i;
      break;
    }
  }

  if (posisi == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  stdout.write(
      'Apakah Anda yakin hapus produk ${katalog[posisi].getnama}? (ya/tidak): ');
  String konfirmasi = (stdin.readLineSync() ?? '').trim().toLowerCase();

  if (konfirmasi == 'ya') {
    katalog.removeAt(posisi);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}
