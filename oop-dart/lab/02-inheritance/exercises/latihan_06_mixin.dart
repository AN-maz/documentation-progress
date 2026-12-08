// Latihan 6 — Mixin
//
// TODO:
// 1. Buat `mixin BisaMenyala { bool menyala = false; void nyalakan() {...} void matikan() {...} }`
//    yang mencetak "$runtimeType menyala" / "$runtimeType mati".
// 2. Buat `mixin BisaDisambungkan { void sambungkan() => print('$runtimeType tersambung'); }`.
// 3. Buat `abstract class Perangkat { String get nama; }`.
// 4. Buat `class Laptop extends Perangkat with BisaMenyala, BisaDisambungkan`
//    dan `class Lampu with BisaMenyala` (tanpa extends).
// 5. Buat `mixin BisaDiisiDaya on Perangkat` yang mencetak "$nama sedang diisi daya".
// 6. Buat `class Ponsel extends Perangkat with BisaMenyala, BisaDiisiDaya`.
// 7. Di main(): uji semua kombinasi.
//
// Petunjuk: mixin dengan `on` hanya boleh dipakai class yang extends tipe itu.

void main() {
  // TODO: mulai di sini
}
