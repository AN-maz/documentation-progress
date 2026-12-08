// Latihan 3 — Redirecting, const, dan factory Constructor
//
// TODO:
// 1. Buat class `Suhu` dengan field final `celsius` (double):
//    - constructor utama `Suhu(this.celsius)`
//    - redirecting `Suhu.dariFahrenheit(double f) : this((f - 32) * 5 / 9)`
//    - redirecting `Suhu.beku() : this(0)`
//    - getter `fahrenheit` dan override toString()
// 2. Buat class `KonfigurasiApp` singleton dengan:
//    - field privat `KonfigurasiApp._(this.nama)`
//    - static `_instance`
//    - `factory KonfigurasiApp.instance()` yang mengembalikan instance yang sama
//    - field `nama` yang bisa diubah
// 3. Di main(): buat dua Suhu dari Fahrenheit, uji apakah dua KonfigurasiApp.instance()
//    itu `identical`, dan buktikan dua `const` object dengan nilai sama juga identical.
//
// Target output (contoh):
//   100.0 C = 212.0 F
//   identik: true
//   const identik: true

void main() {
  // TODO: mulai di sini
}
