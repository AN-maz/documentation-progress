# 📘 Pertemuan 3 — Advanced OOP & Dart Modern

Dart OOP · Intermediate → Advanced Level

## Tujuan Pembelajaran

Setelah selesai memenuhi pertemuan ini, kamu diharapkan mampu:

- Menambah method ke tipe yang sudah ada dengan `extension`.
- Meng-overload operator (`+`, `==`, `<`, `[]`) pada class sendiri.
- Memakai constructor lanjutan: redirecting, `const`, dan `factory`.
- Menerapkan kontrak `toString` / `==` / `hashCode` dengan benar.
- Membuat object yang bisa dipanggil seperti fungsi (`call`).
- Menyederhanakan tipe fungsi dengan `typedef`.
- Membedakan `static` dan anggota instance.
- Mendefinisikan `enum` yang punya field & method.
- Membuat exception sendiri dan menanganinya dengan `try`/`on`/`catch`/`finally`.
- Memakai *class modifier* Dart 3 (`sealed`, `base`, `final`, `interface`).
- Menulis `switch` expression exhaustive di atas `sealed class`.
- Membuat generic class (`class Kotak<T>`).
- Mengenal *extension type* (Dart 3.3) sebagai pembungkus tanpa biaya runtime.

> 📌 Prasyarat: Pertemuan 1 dan 2.

## 3.1 Extension Method

`extension` menambahkan method/getter ke tipe yang **sudah ada** — termasuk tipe bawaan seperti `String` — tanpa mengubah class aslinya dan tanpa inheritance.

```dart
extension StringExt on String {
  String get kapitalAwal {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  bool get isEmail => contains('@') && contains('.');

  String ulang(int kali) => List.filled(kali, this).join(' ');
}

void main() {
  print('purwa'.kapitalAwal);       // Purwa
  print('a@b.com'.isEmail);         // true
  print('abc'.isEmail);             // false
  print('dart'.ulang(3));           // dart dart dart
}
```

Cara kerjanya dan batasannya:

- `on String` menentukan **tipe sasaran**; semua anggota tipe itu bisa dipakai di dalam extension.
- Extension bersifat **static** — dipilih saat compile berdasarkan tipe variabel, bukan tipe runtime. Kalau variabelnya `dynamic`, extension tidak dipakai.
- Satu file boleh punya beberapa extension untuk tipe yang sama; kalau namanya bentrok, import dengan prefix (`as`) untuk memilih.
- Extension **tidak bisa** menambah field, dan tidak bisa mengakses anggota `_` milik library lain.
- Kalau sebuah class punya method dengan nama yang sama, method class **selalu menang**.

## 3.2 Operator Overloading

Dart mengizinkan class-mu mendefinisikan arti operator. Sintaksnya: `operator` diikuti simbol.

```dart
class Uang {
  final int rupiah;
  const Uang(this.rupiah);

  Uang operator +(Uang lain) => Uang(rupiah + lain.rupiah);

  Uang operator -(Uang lain) => Uang(rupiah - lain.rupiah);

  Uang operator -() => Uang(-rupiah); // unary minus

  bool operator >(Uang lain) => rupiah > lain.rupiah;

  @override
  bool operator ==(Object other) => other is Uang && other.rupiah == rupiah;

  @override
  int get hashCode => rupiah.hashCode;

  @override
  String toString() => 'Rp$rupiah';
}

void main() {
  const a = Uang(5000);
  const b = Uang(12000);

  print(a + b);                   // Rp17000
  print(b - a);                   // Rp7000
  print(-a);                      // Rp-5000
  print(b > a);                   // true
  print(a == const Uang(5000));   // true
}
```

Operator yang boleh di-overload:

| Kategori     | Operator                                  |
| ------------ | ----------------------------------------- |
| Aritmetika   | `+` `-` `*` `/` `~/` `%`                  |
| Perbandingan | `<` `>` `<=` `>=` `==`                    |
| Index        | `[]` `[]=` `<<` `>>` `>>>`                |
| Unary        | `-` (negasi) `~`                          |

Aturan penting:

- `!=` **tidak** bisa di-overload — otomatis menjadi negasi `==`.
- `==` harus punya signature `bool operator ==(Object other)`.
- Kalau `==` di-overload, **wajib** ikut meng-overload `hashCode` (lihat 3.4).
- Jangan meng-overload operator kalau artinya tidak intuitif — `+` untuk menggabungkan dua dokumen masih wajar; `+` untuk menghapus data tidak.

## 3.3 Constructor Lanjutan

### Redirecting constructor

Constructor yang tidak membuat object sendiri, tapi **meneruskan** ke constructor lain di class yang sama memakai `this(...)`:

```dart
class Titik {
  final double x;
  final double y;

  Titik(this.x, this.y);

  Titik.asal() : this(0, 0);

  Titik.sumbuX(double x) : this(x, 0);
}

void main() {
  print(Titik(3, 4));       // Instance of 'Titik'
  print(Titik.asal().x);    // 0.0
  print(Titik.sumbuX(9).y); // 0.0
}
```

Redirecting constructor **tidak boleh punya body** (`redirecting constructor can't have a body`) karena tidak ada inisialisasi yang perlu dijalankan — semuanya sudah ditangani constructor tujuan.

### Constructor `const` dan `identical`

Kalau semua field `final` dan nilainya bisa diketahui saat compile, constructor bisa `const`. Object `const` dengan argumen sama akan **dipakai ulang** (canonicalization):

```dart
class Titik {
  final double x;
  final double y;
  const Titik(this.x, this.y);

  @override
  String toString() => 'Titik($x, $y)';
}

void main() {
  const a = Titik(1, 2);
  const b = Titik(1, 2);
  final c = Titik(1, 2);

  print(identical(a, b)); // true  — satu object di memori
  print(identical(a, c)); // false — c dibuat saat runtime
  print(a == c);          // false — belum override == (lihat 3.4)
}
```

Inilah alasan `const` widget di Flutter lebih hemat: object yang sama tidak dibuat ulang.

### Factory constructor

`factory` adalah constructor yang **tidak wajib** membuat instance baru. Ia boleh mengembalikan object yang sudah ada (cache/singleton), atau memilih subclass:

```dart
class Koneksi {
  static Koneksi? _instance;

  final String host;
  int jumlahQuery = 0;

  Koneksi._(this.host);

  factory Koneksi.getInstance() {
    return _instance ??= Koneksi._('localhost');
  }

  factory Koneksi.dariConfig(Map<String, String> config) {
    final host = config['host'] ?? 'localhost';
    return Koneksi._(host);
  }
}

void main() {
  final a = Koneksi.getInstance();
  final b = Koneksi.getInstance();
  final c = Koneksi.dariConfig({'host': 'db.local'});

  print(identical(a, b)); // true  — singleton
  print(identical(a, c)); // false — factory ini membuat object baru
  print(c.host);          // db.local
}
```

Beda `factory` dan constructor biasa:

| Aspek                      | Constructor biasa                  | `factory`                                  |
| -------------------------- | ---------------------------------- | ------------------------------------------ |
| Selalu membuat object baru | ✅                                  | ❌ boleh mengembalikan object lama          |
| Boleh punya body           | ✅                                  | ✅ (body-nya berisi `return`)               |
| Akses `this`               | ✅                                  | ❌ (belum ada object)                       |
| Field initializer list     | ✅                                  | ❌                                          |
| Kapan dipakai              | default                            | singleton, cache, pabrik subclass, parsing  |

## 3.4 Kontrak `toString`, `==`, dan `hashCode`

Tiga method dari `Object` ini bekerja sebagai satu paket. Aturan mainnya:

1. `==` membandingkan **nilai**, bukan alamat memori.
2. Kalau `a == b` bernilai `true`, maka `a.hashCode == b.hashCode` **wajib** `true`.
3. Sebaliknya tidak berlaku: hashCode sama belum tentu `==`.
4. `toString()` dipakai untuk log/debug, bukan untuk perbandingan.

```dart
class Produk {
  final int id;
  final String nama;

  const Produk(this.id, this.nama);

  @override
  String toString() => 'Produk($id, $nama)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Produk && other.id == id && other.nama == nama;

  @override
  int get hashCode => Object.hash(id, nama);
}

void main() {
  final a = Produk(1, 'Laptop');
  final b = Produk(1, 'Laptop');

  print(a == b);                    // true  — nilainya sama
  print(identical(a, b));           // false — object berbeda
  print(a.hashCode == b.hashCode);  // true
  print({a, b}.length);             // 1 — Set menganggapnya duplikat

  final stok = <Produk, int>{a: 5};
  print(stok[b]);                   // 5 — Map menemukan key lewat == dan hashCode
}
```

Kalau `==` di-override tapi `hashCode` tidak, `Set` dan `Map` akan berperilaku aneh: dua object "sama" tetap dianggap dua entri berbeda. Selalu tulis keduanya — IDE bisa membuatkan keduanya otomatis (*Generate → == and hashCode*).

## 3.5 Callable Class

Method bernama `call` membuat object bisa dipanggil seperti fungsi:

```dart
class Penjumlah {
  final int tambahan;
  const Penjumlah(this.tambahan);

  int call(int nilai) => nilai + tambahan;
}

void main() {
  const plusLima = Penjumlah(5);

  print(plusLima(10));      // 15
  print(plusLima.call(10)); // 15 — sama saja

  print([1, 2, 3].map(plusLima).toList()); // [6, 7, 8]
}
```

Karena `plusLima` bisa dipakai di posisi yang mengharapkan fungsi, callable class cocok untuk **fungsi yang butuh state** (misalnya jumlah tambahan) tanpa menulis closure.

## 3.6 `typedef`

`typedef` memberi **nama lain** untuk sebuah tipe. Dua kegunaan utamanya:

**1. Alias untuk tipe fungsi** — membuat signature panjang jadi mudah dibaca:

```dart
typedef Filter = bool Function(int);

bool genap(int n) => n.isEven;

void main() {
  final Filter filter = genap;
  print([1, 2, 3, 4].where(filter).toList()); // [2, 4]
}
```

**2. Alias untuk class** — dipakai kalau nama class panjang atau ingin nama domain yang lebih jelas:

```dart
class PenyimpananProduk {
  final List<String> _data = [];
  void simpan(String nilai) => _data.add(nilai);
  List<String> get semua => List.unmodifiable(_data);
}

typedef Gudang = PenyimpananProduk;

void main() {
  final g = Gudang()..simpan('laptop');
  print(g.semua); // [laptop]
}
```

Sejak Dart 2.13, `typedef` bisa dipakai untuk tipe apa pun (dulu hanya fungsi). Gunakan secukupnya: alias yang terlalu banyak justru menyulitkan pembaca.

## 3.7 `static` — Anggota Milik Class

Anggota `static` dimiliki **class**, bukan object. Tidak butuh instance untuk diakses:

```dart
class Aplikasi {
  static const String nama = 'Belajar OOP';
  static int jumlahInstance = 0;

  final int id;

  Aplikasi() : id = ++jumlahInstance;

  static String info() => '$nama — $jumlahInstance instance dibuat';
}

void main() {
  final a = Aplikasi();
  Aplikasi();

  print(a.id);             // 1
  print(Aplikasi.nama);    // Belajar OOP
  print(Aplikasi.info());  // Belajar OOP — 2 instance dibuat
}
```

Aturan:

- Anggota `static` **tidak bisa** mengakses field/method instance (tidak ada `this`).
- Anggota instance **bisa** mengakses `static`, tapi harus lewat nama class (`Aplikasi.nama`).
- `static` cocok untuk konstanta konfigurasi, counter, dan helper murni (`Matematika.sum(1, 2)`).
- Hindari `static` yang menyimpan state global yang bisa diubah di mana-mana — susah dilacak dan susah diuji.

## 3.8 `enum` — Termasuk Enhanced Enum

`enum` adalah tipe dengan nilai tetap yang sudah diketahui saat compile. Sejak Dart 2.17, enum boleh punya field, constructor, dan method (**enhanced enum**):

```dart
enum Level {
  reguler(1, 'Reguler'),
  premium(2, 'Premium'),
  vip(3, 'VIP');

  const Level(this.poin, this.label);

  final int poin;
  final String label;

  bool get prioritas => poin >= 2;
}

void main() {
  const level = Level.premium;

  print(level.label);      // Premium
  print(level.poin);       // 2
  print(level.name);       // premium
  print(level.index);      // 1
  print(level.prioritas);  // true

  print(Level.values.map((l) => l.label).toList());
  // [Reguler, Premium, VIP]

  print(Level.values.byName('vip')); // Level.vip
}
```

Poin penting:

- Semua nilai enum dipisah koma, dan daftar nilai diakhiri `;` kalau ada anggota lain.
- Constructor enum selalu `const` dan selalu private (tidak bisa dipanggil dari luar).
- `name` = nama nilai (`vip`), `index` = posisi (0, 1, 2), `values` = semua nilai.
- Enum **tidak bisa** di-extend, tapi boleh `implements` interface.
- `switch` atas enum bisa exhaustive tanpa `default` — compiler tahu semua kemungkinannya.

## 3.9 Exception: Membuat dan Menangani Error

Error di aplikasi sebaiknya direpresentasikan sebagai **class**, bukan string. Dart menyediakan `Exception` sebagai penanda, dan kamu bisa membuat class sendiri:

```dart
class ValidasiException implements Exception {
  final String message;

  ValidasiException(this.message);

  @override
  String toString() => 'ValidasiException: $message';
}

void validasi(String username, String password) {
  if (username.isEmpty) throw ValidasiException('username kosong');
  if (password.length < 8) throw ValidasiException('password minimal 8 karakter');
  print('valid: $username');
}

void main() {
  try {
    validasi('purwa', '123');
  } on ValidasiException catch (e) {
    print('gagal: ${e.message}');
  } catch (e) {
    print('error lain: $e');
  } finally {
    print('selesai — blok ini selalu dijalankan');
  }
}
```

Output:

```text
gagal: password minimal 8 karakter
selesai — blok ini selalu dijalankan
```

Isi blok `try`/`catch`:

| Blok                    | Kapan dijalankan                                        |
| ----------------------- | ------------------------------------------------------- |
| `try`                   | kode yang mungkin melempar error                        |
| `on Tipe catch (e)`     | hanya kalau error bertipe `Tipe`                        |
| `catch (e)`             | semua error yang tidak tertangkap `on` sebelumnya       |
| `finally`               | **selalu**, baik error terjadi maupun tidak              |

Catatan praktik:

- `throw` diikuti **object** error: `throw ValidasiException('...')`, bukan string.
- Urutan penting: `on` yang spesifik dulu, `catch` umum di akhir.
- `rethrow` dipakai di dalam `catch` untuk meneruskan error setelah dicatat/di-log.
- Kalau exception tidak tertangani sama sekali, aplikasi berhenti (`Unhandled exception`).
- `finally` adalah tempat menutup resource (koneksi, file) karena selalu dieksekusi.

```dart
class ValidasiException implements Exception {
  final String message;
  ValidasiException(this.message);

  @override
  String toString() => 'ValidasiException: $message';
}

void proses() {
  try {
    throw ValidasiException('data tidak valid');
  } catch (e) {
    print('dicatat di log: $e');
    rethrow; // diteruskan ke pemanggil
  }
}

void main() {
  try {
    proses();
  } on ValidasiException catch (e) {
    print('ditangani di main: ${e.message}');
  }
}
```

## 3.10 `noSuchMethod` — Jalur Terakhir

Kalau method yang tidak ada dipanggil pada tipe `dynamic` (atau class abstrak yang tidak mengimplementasikannya), Dart memanggil `noSuchMethod`:

```dart
class Repositori {
  final String tabel;
  Repositori(this.tabel);

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final method = invocation.memberName; // berupa Symbol, mis. Symbol("cariBerdasarkanId")
    final argumen = invocation.positionalArguments.join(', ');
    return 'SELECT * FROM $tabel WHERE $method = $argumen';
  }
}

void main() {
  dynamic repo = Repositori('produk');
  print(repo.cariBerdasarkanId(7));
}
```

Output:

```text
SELECT * FROM produk WHERE Symbol("cariBerdasarkanId") = 7
```

`Invocation` juga menyediakan `namedArguments` untuk argumen bernama. Kalau butuh nama method sebagai `String` (bukan `Symbol`), kamu perlu `dart:mirrors` — dan itu hanya tersedia di Dart VM, tidak di Flutter.

`noSuchMethod` dipakai library seperti mock/test dan ORM bergaya "method name → query". Untuk kode aplikasi biasa, hampir selalu lebih baik menulis method yang jelas — fitur ini mematikan type safety (`dynamic`).

## 3.11 Class Modifier Dart 3

Dart 3 menambahkan pengubah yang menyatakan **niat** sebuah class terhadap kode lain:

| Modifier             | Boleh di-extend | Boleh di-implement | Catatan                                   |
| -------------------- | --------------- | ------------------ | ----------------------------------------- |
| `class` (default)    | ✅              | ✅                 | perilaku lama                             |
| `abstract class`     | ✅              | ✅                 | tidak bisa diinstansiasi                  |
| `base class`         | ✅              | ❌                 | implementasi wajib diwarisi               |
| `interface class`    | ❌              | ✅                 | hanya kontrak                             |
| `final class`        | ❌              | ❌                 | tertutup total (di luar library-nya)      |
| `sealed class`       | ✅ (satu library) | ❌               | implicit abstract, switch jadi exhaustive |
| `mixin class`        | ✅              | ✅                 | bisa dipakai sebagai `mixin` dan `class`  |

```dart
abstract interface class Penyimpanan {
  void simpan(String nilai);
  List<String> semua();
}

final class PenyimpananMemori implements Penyimpanan {
  final List<String> _data = [];

  @override
  void simpan(String nilai) => _data.add(nilai);

  @override
  List<String> semua() => List.unmodifiable(_data);
}

void main() {
  final s = PenyimpananMemori()..simpan('apel');
  print(s.semua()); // [apel]
}
```

- `abstract interface class` = kontrak murni, tidak bisa di-extend.
- `final class` = tidak bisa di-extend **dan** tidak bisa di-implement dari library lain — pilihan aman untuk class internal.
- Modifier ini tidak mengubah performa, hanya membatasi cara class dipakai.

## 3.12 Pattern Matching pada `sealed class`

`sealed` membuat semua subclass wajib berada di library yang sama, sehingga compiler tahu **semua kemungkinan** tipenya. Hasilnya: `switch` bisa exhaustive tanpa `default`.

```dart
sealed class Bentuk {
  const Bentuk();
}

final class Persegi extends Bentuk {
  final double sisi;
  const Persegi(this.sisi);
}

final class Lingkaran extends Bentuk {
  final double jariJari;
  const Lingkaran(this.jariJari);
}

double luas(Bentuk b) => switch (b) {
      Persegi(:final sisi) => sisi * sisi,
      Lingkaran(:final jariJari) => 3.14159 * jariJari * jariJari,
    };

String kategori(Bentuk b) => switch (b) {
      Persegi(:final sisi) when sisi > 10 => 'persegi besar',
      Persegi() => 'persegi kecil',
      Lingkaran() => 'lingkaran',
    };

void main() {
  print(luas(const Persegi(4)).toStringAsFixed(2));   // 16.00
  print(luas(const Lingkaran(7)).toStringAsFixed(2)); // 153.94
  print(kategori(const Persegi(20)));                 // persegi besar
  print(kategori(const Persegi(3)));                  // persegi kecil
  print(kategori(const Lingkaran(1)));                // lingkaran
}
```

Yang perlu diingat:

- `switch` expression mengembalikan nilai — tidak butuh `return` atau `break`.
- `Persegi(:final sisi)` adalah *object pattern* yang langsung mengikat field `sisi`.
- `when` menambahkan **guard** (syarat tambahan).
- Kalau nanti ada `final class Segitiga extends Bentuk`, `luas()` **gagal compile** sampai kamu menambahkan case-nya. Inilah keuntungan utama `sealed`: menambah tipe baru memaksa semua pemakaian ikut diperbarui — bukan bug tersembunyi saat runtime.

## 3.13 Generic Class

Generic membuat class bekerja untuk banyak tipe tanpa kehilangan type safety:

```dart
class Kotak<T> {
  T isi;
  Kotak(this.isi);

  T ambil() => isi;

  @override
  String toString() => 'Kotak<$T>($isi)';
}

void main() {
  print(Kotak<int>(10));         // Kotak<int>(10)
  print(Kotak<String>('apel'));  // Kotak<String>(apel)

  final daftar = <Kotak<num>>[Kotak<int>(1), Kotak<double>(2.5)];
  print(daftar.map((k) => k.isi).toList()); // [1, 2.5]
}
```

- `T` adalah **type parameter**; bisa lebih dari satu: `class Pasangan<K, V>`.
- `Kotak<int>` hanya bisa berisi `int` — salah tipe ditolak saat compile (bandingkan dengan `dynamic` yang baru gagal saat runtime).
- `List<T>`, `Set<T>`, `Map<K, V>` yang kamu pakai sehari-hari adalah generic juga.
- Generic bisa dibatasi: `class Kotak<T extends num>` hanya menerima `num` dan turunannya.

## 3.14 Extension Type (Dart 3.3)

*Extension type* membungkus tipe lain dengan **nol biaya runtime** — saat dijalankan, nilainya benar-benar tipe aslinya:

```dart
extension type IdPesanan(int nilai) {
  String get format => 'ORD-$nilai';
  bool get valid => nilai > 0;
}

void main() {
  final id = IdPesanan(42);

  print(id.format); // ORD-42
  print(id.nilai);  // 42
  print(id.valid);  // true
  print(id is int); // true — tidak ada object pembungkus
}
```

Kegunaannya: memberi nama & method khusus pada tipe primitif (misalnya `IdPesanan` vs `int` biasa) tanpa menambah alokasi memori. Ini fitur lanjutan — cukup kamu tahu ada, tidak perlu dipakai di latihan.

## Ringkasan Pertemuan 3

- `extension` menambah method ke tipe yang sudah ada; bersifat static dan tidak bisa menambah field.
- Operator bisa di-overload, kecuali `!=`; `==` wajib berpasangan dengan `hashCode`.
- `Titik.asal() : this(0, 0)` = redirecting constructor (tanpa body).
- `const` constructor membuat object di-canonicalize → `identical()` true.
- `factory` bisa mengembalikan object yang sudah ada (singleton/cache) dan wajib `return`.
- Kontrak equality: `a == b` → `a.hashCode == b.hashCode`; pakai `Object.hash(...)`.
- Method `call` membuat object bisa dipanggil seperti fungsi.
- `typedef` memberi alias untuk tipe fungsi maupun class.
- `static` = milik class; tidak bisa mengakses anggota instance.
- Enhanced `enum` boleh punya field, constructor, dan method.
- Exception buatan sendiri dibuat dengan `implements Exception`; tangani dengan `try`/`on`/`catch`/`finally`.
- `sealed class` + `switch` expression = pattern matching exhaustive yang dicek compiler.
- `class Kotak<T>` memberi tipe parameter tanpa kehilangan type safety.
- `extension type` memberi pembungkus bertenaga nol untuk tipe primitif.

---

## Praktik

Latihan untuk pertemuan ini ada di folder lab:

👉 [`../lab/03-advanced-oop/`](../lab/03-advanced-oop/README.md)

Folder lab berisi:

- `README.md` — brief latihan dan checklist progres.
- `exercises/` — latihan kecil (extension, operator, factory, equality, enum, exception, sealed).
- `toko_daring.dart` — Project 3 (Toko Daring: enum, exception, operator, sealed pembayaran).
- `solusi/` — jawaban referensi (buka setelah mencoba).
