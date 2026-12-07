import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  bool jalan = true; // untuk perulangan menu (while)
  List<Produk> katalog = []; // list produk untuk menampung objek susu steril & uht
  int nomor = 1; // auto-increment untuk id

  tampilmenu() {
    stdout.writeln('==========================');
    stdout.writeln('--Supermarket Apa Adanya--');
    stdout.writeln('==========================');
    stdout.writeln('1. Tambah Produk');
    stdout.writeln('2. Lihat Produk');
    stdout.writeln('3. Update Produk');
    stdout.writeln('4. Hapus Produk');
    stdout.writeln('==========================');
  }

  // While

  tambahproduk() {
    stdout.writeln('-- Tambah Produk --');
    stdout.writeln('==========================');
    stdout.writeln('1. Produk Susu Steril');
    stdout.writeln('2. Produk Susu UHT');
    stdout.writeln('==========================');
    stdout.write('Pilih Produk (1/2): ');
    var input = int.parse(stdin.readLineSync()!.trim()); // membaca input angka dari user & mengubah string ke int
    switch (input) {

      // objek susu steril
      case 1:
        stdout.write('Nama Produk Susu Steril : ');
        var inputnama = stdin.readLineSync()!.trim();

        stdout.write('Harga Produk Susu Steril : ');
        var inputharga = double.parse(stdin.readLineSync()!.trim()); // mengubah input string menjadi angka desimal (double)
        
        stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
        var inputkemasan = int.parse(stdin.readLineSync()!.trim());
        var kemasan;
        if (inputkemasan == 1) {
          kemasan = 'Kaca';
        } else if (inputkemasan == 2) {
          kemasan = 'Kaleng';
        } else {
          kemasan = '';
        }

        stdout.write('Apakah ada Diskon (y/t) : ');
        var verifdiskon = stdin.readLineSync()!.toLowerCase().trim();
        var inputdiskon = 0;
        if (verifdiskon == 'y' || verifdiskon == 'ya') {
          stdout.write('Berapa persen diskon ? (tanpa %): ');
          inputdiskon = int.parse(stdin.readLineSync()!.trim());
        }

        var produkbaru = Produksususteril(
          id: nomor,
          nama: inputnama,
          harga: inputharga,
          kemasan: kemasan,
        );

        // jika ada diskon, hitung potongan lewat mixin
        if (inputdiskon > 0) {
          produkbaru.sethargadiskon = produkbaru.hargaDiskon(
            inputdiskon,
            produkbaru.getharga,
          );
        }
        katalog.add(produkbaru);
        break;

      // objek susu uht
      case 2:
        stdout.write('Nama Produk Susu UHT : ');
        var inputnama = stdin.readLineSync()!.trim();

        stdout.write('Harga Produk Susu UHT : ');
        var inputharga = double.parse(stdin.readLineSync()!.trim()); // mengubah input string menjadi angka desimal (double)

        stdout.write('Rasa Produk Susu UHT: ');
        var inputrasa = stdin.readLineSync()!.trim();

        var produkbaru = Produksusuuht(
          id: nomor,
          nama: inputnama,
          harga: inputharga,
          rasa: inputrasa,
        );
        katalog.add(produkbaru); // menyimpan objek ke dalam list katalog
        break;
      default:
    }
    nomor++; // menaikkan angka id untuk produk berikutnya agar tidak bentrok
    print('Produk berhasil ditambahkan');
  }

  lihatproduk() {
    stdout.writeln('-- Lihat Produk --');
    stdout.writeln('==========================');
    var nomor = 1; // nomor urut tampilan baris (berbeda dengan id produk)
    if (katalog.length == 0) {
      print('Katalog masih kosong');
    } else {
      for (var element in katalog) {
        if (element is Produksususteril) {
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak ada Diskon'}',
          );
        } else if (element is Produksusuuht) {
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
          );
        }
        nomor++;
      }
    }
  }

  hapusproduk() {
    lihatproduk(); // menampilkan daftar agar user tahu id mana yang ingin dihapus
    if (katalog.length > 0) {
      stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
      var input = int.parse(stdin.readLineSync()!.trim());
      var posisi = -1;
      var produkterpilih;
      for (var i = 0; i < katalog.length; i++) {
        if (katalog[i].getid == input) {
          produkterpilih = katalog[i];
          posisi = i;
          break;
        }
      }

      if (posisi == -1) {
        print('Produk tidak ada dalam list');
      } else {
        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (y/t): '
        );
        var verifinput = stdin.readLineSync()!.toLowerCase().trim();
        if (verifinput == 'y' || verifinput == 'ya') {
          katalog.removeAt(posisi);
          print('Produk berhasil dihapus');
        } else {
          print('Produk tidak jadi dihapus');
        }
      }
    }
  }

  updateproduk() {
    lihatproduk(); // menampilkan daftar agar user tahu id mana yang ingin dihapus
    if (katalog.isNotEmpty) {
      stdout.write('Pilih id produk yang mau diupdate (1/2/3...) : ');
      var input = int.parse(stdin.readLineSync()!.trim());
      var posisi = -1;
      Produk? produkterpilih;

      // cari produk berdasarkan id
      for (var i = 0; i < katalog.length; i++) {
        if (katalog[i].getid == input) {
          produkterpilih = katalog[i];
          posisi = i;
          break;
        }
      }

      if (posisi == -1 || produkterpilih == null) {
        print('Produk tidak ada dalam list');
      } else {
        stdout.writeln('-- Update Produk: ${produkterpilih.getnama} --');

        // cek tipe produk menggunakan 'is' dan update via Setter
        if (produkterpilih is Produksususteril) {
          stdout.write('Nama Baru (${produkterpilih.getnama}) : ');
          produkterpilih.setnama = stdin.readLineSync()!.trim();

          stdout.write('Harga Baru (${produkterpilih.getharga}) : ');
          var hargaBaru = double.parse(stdin.readLineSync()!.trim());
          produkterpilih.setharga = hargaBaru;

          stdout.write(
              'Kemasan Baru (1. Kaca / 2. Kaleng) [Saat ini: ${produkterpilih.getkemasan}]: ');
          var inputkemasan = int.parse(stdin.readLineSync()!.trim());
          if (inputkemasan == 1) {
            produkterpilih.setkemasan = 'Kaca';
          } else if (inputkemasan == 2) {
            produkterpilih.setkemasan = 'Kaleng';
          }

          stdout.write('Apakah ada Diskon? (y/t) : ');
          var verifdiskon = stdin.readLineSync()!.toLowerCase().trim();
          if (verifdiskon == 'y' || verifdiskon == 'ya') {
            stdout.write('Berapa persen diskon ? (tanpa %): ');
            var inputdiskon = int.parse(stdin.readLineSync()!.trim());
            produkterpilih.sethargadiskon =
                produkterpilih.hargaDiskon(inputdiskon, hargaBaru);
          } else {
            produkterpilih.sethargadiskon = 0; // reset diskon jika memilih 'tidak'
          }
          print('Produk Susu Steril berhasil diupdate!');

        } else if (produkterpilih is Produksusuuht) {
          stdout.write('Nama Baru (${produkterpilih.getnama}) : ');
          produkterpilih.setnama = stdin.readLineSync()!.trim();

          stdout.write('Harga Baru (${produkterpilih.getharga}) : ');
          produkterpilih.setharga = double.parse(stdin.readLineSync()!.trim());

          stdout.write('Rasa Baru (${produkterpilih.getrasa}) : ');
          produkterpilih.setrasa = stdin.readLineSync()!.trim();

          print('Produk Susu UHT berhasil diupdate!');
        }
      }
    }
  }

  while (jalan == true) {
    tampilmenu();
    stdout.write('Pilih Menu (1/2/3/4): ');
    var input = int.parse(stdin.readLineSync()!.trim());
    switch (input) {
      case 1:
        tambahproduk();
        break;
      case 2:
        lihatproduk();
        break;
      case 3:
        updateproduk();
        break;
      case 4:
        hapusproduk();
        break;
      default:
        print('Menu tidak valid.');
    }
  }
}
