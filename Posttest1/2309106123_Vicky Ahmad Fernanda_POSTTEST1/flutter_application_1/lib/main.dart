import 'dart:io';

//class utama
class Batu {
  String nama_batu;
  int umur_batu;
  String jenis_batu;
  String? deskripsi_batu; // nullable

  Batu({
    required this.nama_batu,
    required this.umur_batu,
    required this.jenis_batu,
    this.deskripsi_batu,
  });

  void informasiBatu(){
    print("Lihat Jenis Batu");
    print("Nama Batu: $nama_batu");
    print("Umur Batu: $umur_batu");
    print("Jenis Batu: $jenis_batu");
    print("Deskripsi Batu: ${(deskripsi_batu?.isNotEmpty ?? false) 
      ? deskripsi_batu 
      : "Tidak ada deskripsi"}"); //operator Ternary Operator
  }
}

class EnsklopediaBatu {
  List<Batu> daftarBatu = [];
   void tambahBatu() {
    stdout.write("Masukkan Nama Batu: ");
    String? nama_batu = stdin.readLineSync();

    stdout.write("Masukkan Umur Batu (dalam juta tahun): ");
    int? umur_batu = int.tryParse(stdin.readLineSync() ?? '');

    stdout.write("Masukkan Jenis Batu: ");
    String? jenis_batu = stdin.readLineSync();

    stdout.write("Masukkan Deskripsi Batu (opsional): ");
    String? deskripsi_batu = stdin.readLineSync();

    if (nama_batu != null && umur_batu != null && jenis_batu != null) {
      Batu batuBaru = Batu(
        nama_batu: nama_batu,
        umur_batu: umur_batu,
        jenis_batu: jenis_batu,
        deskripsi_batu: deskripsi_batu,
      );
      daftarBatu.add(batuBaru);
      print("Batu $nama_batu berhasil ditambahkan ke ensiklopedia.");
    } else {
      print("Input tidak valid. Batu gagal ditambahkan.");
    }
  }

  void lihatJenisBatu() {
    if (daftarBatu.isEmpty) {
      print("Tidak ada batu dalam ensiklopedia.");
    } else {
      print("-------------------------");
      print("Daftar Jenis Batu:");
      for (var batu in daftarBatu) {
        batu.informasiBatu();
        print("-------------------------");
      }
    }
  }


  void hapusBatu() {
    stdout.write("Masukkan Nama Batu yang Ingin Dihapus: ");
    String? nama_batu = stdin.readLineSync();
    if (nama_batu != null) {
      daftarBatu.removeWhere((batu) => batu.nama_batu == nama_batu);
      print("Batu $nama_batu berhasil dihapus dari ensiklopedia.");
    } else {
      print("Input tidak valid. Batu gagal dihapus.");
    }
  }
}

void main(){
  EnsklopediaBatu ensiklopedia = EnsklopediaBatu();
  while(true){
    print("1. Tambah Batu ");
    print("2. Lihat Jenis Batu");
    print("3. Hapus Batu");
    print("4. Keluar");
    stdout.write("{Pilih Menu} : ");
    String? pilih = stdin.readLineSync();
    switch(pilih){
      case "1":
        ensiklopedia.tambahBatu();
        break;
      case "2":
        ensiklopedia.lihatJenisBatu();
        break;
      case "3":
        ensiklopedia.hapusBatu();
        break;
      case "4":
        print("Terima Kasih");
        exit(0);
      default:
        print("Menu Tidak Tersedia");
    }
    
  }

}