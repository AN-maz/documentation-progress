// Latihan 4 — Konversi tipe
//
// Data dari keyboard selalu berupa String, jadi konversi tipe wajib dipakai.
//
// TODO:
// 1. Parsa String '25' menjadi int, lalu tambahkan 5 dan cetak hasilnya.
// 2. Parsa String '87.5' menjadi double, lalu cetak dengan 1 desimal
//    memakai toStringAsFixed(1).
// 3. Gunakan int.tryParse() pada String 'abc' dan tangani hasilnya
//    (nilai null) tanpa membuat program crash.
// 4. Ubah double 87.6 menjadi int (toInt) dan cetak keduanya.

void main() {
  // TODO: mulai di sini
  String a = "5";
  int angka = int.parse(a);

  print("Hasil");
  print(angka + 1);

  // soal 2
  String p = "87.4123";
  double p_parse = double.parse(p);
  print(p_parse.toStringAsFixed(1));

  // soal 3 
  String abjat = "123";
  int? ab_konversi = int.tryParse(abjat);

  print(ab_konversi);

  // soal 4
  double nilai = 87.6;
  print("soal no.4: ${nilai.toInt()}");
  print("soal no.4: ${nilai.round()}");


}
