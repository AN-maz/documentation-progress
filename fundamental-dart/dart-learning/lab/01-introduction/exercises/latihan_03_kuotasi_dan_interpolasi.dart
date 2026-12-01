// Latihan 3 — String, kutip, dan interpolasi
//
// TODO:
// 1. Buat variabel String nama dan String jurusan.
// 2. Tampilkan dengan string interpolation ($nama).
// 3. Tampilkan juga dengan operator + (gabungan string).
// 4. Cetak panjang string memakai .length.
//
// Perhatikan: Dart memakai kutip tunggal ' dan kutip ganda " secara bergantian
// untuk string yang mengandung karakter kutip.

void main() {
  String nama = 'Purwa';
  String jurusan = 'Informatika';

  print('Nama: $nama');
  print('Jurusan: $jurusan');
  // TODO: tampilkan "${nama} dari jurusan ${jurusan}", versi operator +,
  //       dan panjang string (nama.length)

  print('${nama} dari jurusan ${jurusan}');
  print(nama.length);
}
