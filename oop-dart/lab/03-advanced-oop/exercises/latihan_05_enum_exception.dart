// Latihan 5 — Enhanced Enum & Exception
//
// TODO:
// 1. Buat `enum Prioritas` dengan nilai `rendah(1)`, `sedang(2)`, `tinggi(3)`
//    yang punya field `level` (int), constructor const, dan getter `label`
//    (huruf besar dari `name`).
// 2. Buat `class Tugas` dengan field `judul` (String) dan `prioritas` (Prioritas),
//    serta override toString() -> "[<label>] <judul>".
// 3. Buat `class TugasKosongException implements Exception` dengan field `message`
//    dan toString() yang menyertakan nama class-nya.
// 4. Buat fungsi `void tambahTugas(List<Tugas> daftar, String judul, Prioritas p)`
//    yang melempar TugasKosongException kalau judul kosong.
// 5. Di main(): tambah 3 tugas (satu memicu exception di dalam try/on/finally),
//    urutkan berdasarkan level prioritas, dan cetak semuanya.
//
// Petunjuk: `daftar.sort((a, b) => b.prioritas.level.compareTo(a.prioritas.level))`.

void main() {
  // TODO: mulai di sini
}
