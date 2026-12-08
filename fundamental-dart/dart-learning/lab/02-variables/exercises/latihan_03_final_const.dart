// Latihan 3 — final vs const
//
// TODO:
// 1. Buat variabel 'const' untuk PI (3.14) dan nama kursus.
// 2. Buat variabel 'final' yang nilainya dihitung saat runtime
//    (misal: DateTime.now() atau hasil perkalian).
// 3. Cetak semua variabel tersebut.
// 4. Coba (secara sengaja) mengubah nilai variabel const dan final,
//    lalu amati pesan error yang muncul di terminal.
//
// Catatan: baris yang error akan membuat program gagal jalan.
// Hapus/komentari baris itu setelah kamu melihat pesannya.

void main() {
  // TODO: mulai di sini

  const PI = 3.14;
  const String namaKursus = 'Dat fundamental';

  final DateTime waktu = DateTime.now();

  print(PI);
  print(namaKursus);
  print(waktu);
  
}
