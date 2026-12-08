// Project 3 — Toko Daring
//
// Ikuti ketentuan pada lab/03-advanced-oop/README.md.
//
// TODO:
// 1. `typedef Notifikasi = void Function(String pesan);`
// 2. `extension RupiahFormat on int` -> getter `rupiah` dengan pemisah titik ("Rp9.500.000").
// 3. `enum MetodeBayar` (enhanced): transfer('Transfer Bank', 0),
//    ewallet('E-Wallet', 2500), cod('COD', 5000) dengan field label & biayaAdmin.
// 4. `sealed class Pembayaran` + tiga `final class` turunan:
//    PembayaranTransfer(bank), PembayaranEwallet(provider), PembayaranCod().
//    Masing-masing punya getter `ringkasan`.
// 5. `class StokHabisException implements Exception` dengan kode, diminta, tersedia.
// 6. `class Produk`: kode, nama, harga, stok; `==` berdasarkan kode; hashCode;
//    toString memakai format rupiah.
// 7. `class Keranjang`: Map<Produk, int>, `tambah()` yang melempar StokHabisException,
//    operator `+` untuk menggabung keranjang, getter subtotal & jumlahBarang, cetak().
// 8. Fungsi `String biayaAdminInfo(Pembayaran)` memakai switch expression atas enum.
// 9. Di main(): dua keranjang, gabungkan, cetak, hitung total dengan biaya admin,
//    panggil notifikasi (typedef), uji exception dalam try/on/finally,
//    dan buktikan lookup Map<Produk, int> memakai object baru dengan kode sama.

void main() {
  print('=== TOKO DARING ===');

  // TODO: mulai di sini
}
