import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

List<Produk> katalog = [];
int nomor = 1;

const String garis = '==========================';

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih Menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();
    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print(garis);
  print('--Supermarket Apa Adanya--');
  print(garis);
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print(garis);
}

void tambahproduk() {
  print('-- Tambah Produk --');
  print(garis);
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  print(garis);
  stdout.write('Pilih Produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    stdout.write('Nama Produk Susu Steril : ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk Susu Steril : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = pilihKemasan == '1'
        ? 'Kaca'
        : pilihKemasan == '2'
            ? 'Kaleng'
            : '';

    stdout.write('Apakah ada Diskon (ya/tidak) : ');
    String? adaDiskon = stdin.readLineSync();
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Berapa persen diskon ? (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    Produksususteril susu = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );
    if (persen > 0) {
      susu.sethargadiskon = susu.hargaDiskon(persen, harga);
    }
    katalog.add(susu);
  } else if (jenis == '2') {
    stdout.write('Nama Produk Susu UHT : ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk Susu UHT : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write('Rasa Produk Susu UHT: ');
    String rasa = stdin.readLineSync() ?? '';

    katalog.add(Produksusuuht(id: nomor, nama: nama, harga: harga, rasa: rasa));
  } else {
    print('Jenis produk tidak valid');
    return;
  }

  nomor++;
  print('Produk berhasil ditambahkan');
}

void lihatproduk() {
  print('-- Lihat Produk --');
  print(garis);
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }
  int no = 1;
  for (var element in katalog) {
    if (element is Produksususteril) {
      String diskon = element.gethargadiskon > 0
          ? '${element.gethargadiskon}'
          : 'Tidak ada Diskon';
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getkemasan} | $diskon');
    } else if (element is Produksusuuht) {
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getrasa}');
    }
    no++;
  }
}

void hapusproduk() {
  lihatproduk();
  if (katalog.isEmpty) return;

  stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  stdout.write(
      'Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ');
  String? konfirmasi = stdin.readLineSync();
  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}
