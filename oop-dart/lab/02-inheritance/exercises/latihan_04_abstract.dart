// Latihan 4 — Abstract Class & Abstract Method
//
// TODO:
// 1. Buat `abstract class Pegawai` dengan:
//    - field final `nama`
//    - abstract getter `String get posisi`
//    - abstract method `double hitungGaji()`
//    - method konkret `void cetakSlip()` yang mencetak
//      "<nama> (<posisi>): Rp<gaji>"
// 2. Buat `class PegawaiTetap extends Pegawai` dengan field `gajiPokok` dan
//    `tunjangan`; hitungGaji() = gajiPokok + tunjangan; posisi = 'Tetap'.
// 3. Buat `class PegawaiHarian extends Pegawai` dengan `upahPerHari` dan `jumlahHari`;
//    hitungGaji() = upahPerHari * jumlahHari; posisi = 'Harian'.
// 4. Di main(): buat List<Pegawai>, isi kedua jenis, panggil cetakSlip().
// 5. Coba instansiasi `Pegawai('x')` (di komentar) dan jelaskan errornya.
//
// Target output (contoh):
//   Purwa (Tetap): Rp9500000.0
//   Budi (Harian): Rp2800000.0

void main() {
  // TODO: mulai di sini
}
