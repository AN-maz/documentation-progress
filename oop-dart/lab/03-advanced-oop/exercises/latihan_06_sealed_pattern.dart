// Latihan 6 — Sealed Class & Pattern Matching
//
// TODO:
// 1. Buat `sealed class Notifikasi` dengan field final `pesan` (String),
//    lalu tiga subclass:
//    - `final class NotifikasiEmail extends Notifikasi` (+ field `email`)
//    - `final class NotifikasiSms extends Notifikasi` (+ field `nomor`)
//    - `final class NotifikasiPush extends Notifikasi` (+ field `deviceId`)
// 2. Buat fungsi `String kirim(Notifikasi n)` memakai `switch` **expression**
//    dengan object pattern:
//    - email -> "email ke <email>: <pesan>"
//    - sms   -> "sms ke <nomor>: <pesan>"
//    - push  -> "push ke <deviceId>: <pesan>"
// 3. Tambahkan satu subclass baru (mis. `NotifikasiWa`), jalankan `dart analyze`,
//    dan perhatikan bahwa `switch` jadi error karena tidak exhaustive.
//    Setelah itu lengkapi case-nya.
// 4. Di main(): kirim satu notifikasi untuk tiap tipe.
//
// Petunjuk: pola `NotifikasiEmail(:final email)` mengikat field email.

void main() {
  // TODO: mulai di sini
}
