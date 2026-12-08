// Project 1 — Profil Mahasiswa
//
// Ikuti ketentuan pada lab/01-class-object/README.md.
//
// TODO:
// 1. Buat class `Mahasiswa` dengan field:
//    - `nim`  : final String
//    - `nama` : final String
//    - `umur` : int (default 18)
//    - `_ipk` : double private, diisi lewat constructor
// 2. Constructor utama: Mahasiswa(this.nim, this.nama, {this.umur = 18, double ipk = 0})
//    memakai initializer list untuk validasi ipk (0.0 - 4.0).
// 3. Getter `ipk` dan setter `ipk` dengan validasi yang sama.
// 4. Getter `predikat` -> 'A' (>= 3.5), 'B' (>= 3.0), 'C' (>= 2.0), 'D' (< 2.0).
// 5. Getter `lulus` -> true kalau ipk >= 2.0.
// 6. Method `ringkasan()` mengembalikan string satu baris.
// 7. Override toString().
// 8. Di main(): buat 3 mahasiswa (satu tanpa ipk, satu lewat cascade),
//    cetak ringkasan semuanya, lalu cetak jumlah yang lulus.
//    Bungkus percobaan ipk = 5.0 dengan try-catch ArgumentError.
//
// Petunjuk:
// - Validasi di setter dan di constructor supaya objek tidak pernah tidak valid.
// - throw ArgumentError('IPK harus di antara 0.0 dan 4.0') untuk nilai salah.

void main() {
  print('=== PROFIL MAHASISWA ===');

  // TODO: mulai di sini
}
