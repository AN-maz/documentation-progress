// Latihan 1 — Deklarasi variabel
//
// TODO:
// 1. Deklarasikan 4 variabel: nama (String), umur (int), tinggi (double),
//    aktif (bool) — gunakan tipe eksplisit.
// 2. Cetak semua variabel dengan print().
// 3. Ubah nilai umur, lalu cetak lagi.
// 4. Deklarasikan variabel baru dengan 'var' dan cetak tipe datanya
//    memakai .runtimeType.

void main() {
  // TODO: mulai di sini

  String nama = "Purwa";
  int umur = 10;
  double tinggi = 179.99;
  bool hidup = true;

  print('nama : $nama \n umur: $umur \n tinggi: $tinggi \n hidup: $hidup');

  nama = "purwa2";
  print("ganti nama : $nama");
  
  var baru = 10.9;

  print(baru.runtimeType);
  
}
