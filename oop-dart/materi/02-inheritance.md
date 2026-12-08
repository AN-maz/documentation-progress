# 📘 Pertemuan 2 — Inheritance, Abstract, Interface & Mixin

Dart OOP · Intermediate Level

## Tujuan Pembelajaran

Setelah selesai memenuhi pertemuan ini, kamu diharapkan mampu:

- Menurunkan class dengan `extends` dan menjelaskan apa saja yang ikut diwarisi.
- Meng-override method (dan field) dengan aman memakai `@override`.
- Memanggil anggota parent lewat `super`, termasuk super constructor.
- Menjelaskan peran class `Object` sebagai akar semua tipe.
- Memakai polymorphism tanpa `if` berantai yang berisi `is`.
- Memecah kode ke beberapa file dengan `import`.
- Membuat `abstract class` dan abstract method sebagai kontrak.
- Menerapkan enkapsulasi dengan `_`, getter, dan setter.
- Membuat interface dengan `implements`, termasuk multiple interface.
- Memakai `mixin` untuk berbagi perilaku lintas class yang tidak sewaris.

> 📌 Prasyarat: Pertemuan 1 (`class`, field, method, constructor, getter/setter).

## 2.1 Inheritance dengan `extends`

Inheritance (pewarisan) membuat sebuah class **mewarisi** field dan method class lain. Class yang mewarisi disebut **child** (subclass), yang diwarisi disebut **parent** (superclass).

```dart
class Karyawan {
  String nama = '';
  int gaji = 0;

  void kerja() {
    print('$nama sedang bekerja');
  }
}

class Manajer extends Karyawan {
  int jumlahBawahan = 0;

  void rapat() {
    print('$nama memimpin rapat dengan $jumlahBawahan orang');
  }
}

void main() {
  final manajer = Manajer()
    ..nama = 'Purwa'
    ..gaji = 12000000
    ..jumlahBawahan = 5;

  manajer.kerja();  // diwarisi dari Karyawan
  manajer.rapat();  // milik Manajer sendiri

  print('${manajer.nama} - ${manajer.gaji}'); // Purwa - 12000000
}
```

Aturan penting:

| Aturan                                   | Contoh                                              |
| ---------------------------------------- | --------------------------------------------------- |
| Satu class hanya punya **satu** parent    | `class A extends B` — `extends` tidak bisa dirangkai dua kali |
| Satu parent boleh punya **banyak** child  | `Manajer extends Karyawan`, `Staf extends Karyawan` |
| Child mewarisi semua field & method publik | `manajer.kerja()` bisa dipanggil                    |
| Parent **tidak** mewarisi milik child     | `Karyawan()` tidak punya `.rapat()`                 |
| Child **bukan** bagian dari parent        | `Karyawan k = Manajer()` boleh; `Manajer m = Karyawan()` tidak |

Arah pewarisan selalu "spesifik ke umum": `Manajer` **adalah** `Karyawan`, tapi `Karyawan` belum tentu `Manajer`. Ini yang membuat baris terakhir tabel di atas masuk akal.

## 2.2 Method Overriding

Child boleh **mendeklarasikan ulang** method parent dengan nama yang sama. Ini disebut overriding:

```dart
class Karyawan {
  String nama = '';

  void kerja() {
    print('$nama bekerja sesuai SOP');
  }
}

class Manajer extends Karyawan {
  @override
  void kerja() {
    print('$nama mengawasi tim dan bekerja');
  }
}

void main() {
  Karyawan()
    ..nama = 'Budi'
    ..kerja(); // Budi bekerja sesuai SOP

  Manajer()
    ..nama = 'Purwa'
    ..kerja(); // Purwa mengawasi tim dan bekerja
}
```

Aturan overriding:

- **Signature harus sama** — nama method, jumlah & tipe parameter, dan tipe return. Beda sedikit → error `invalid_override`.
- Return type boleh **lebih spesifik** (covariant), misalnya parent `Object` → child `String`. Sebaliknya tidak boleh.
- Selalu tulis `@override`. Tanpa itu kode tetap jalan, tapi salah ketik nama method tidak akan ketahuan — dan linter langsung menegur.
- Annotation `@override` berasal dari `dart:core`, tidak perlu import.

### Field overriding

Field juga bisa di-override, walaupun jarang dipakai karena membingungkan:

```dart
class Person {
  String nama = 'Person';
}

class Dosen extends Person {
  @override
  String nama = 'Dosen';
}

void main() {
  print(Person().nama); // Person
  print(Dosen().nama);  // Dosen
}
```

Masalahnya: field di parent tetap ada di memori, jadi satu object punya dua slot `nama`. Kalau butuh nilai berbeda, lebih baik jadikan method/getter yang di-override.

## 2.3 `super` dan Super Constructor

`super` merujuk ke bagian parent dari object. Dipakai untuk memanggil method parent yang sudah di-override:

```dart
class Bentuk {
  int jumlahSisi() => 0;

  String deskripsi() => 'Bentuk dengan ${jumlahSisi()} sisi';
}

class Persegi extends Bentuk {
  @override
  int jumlahSisi() => 4;

  int jumlahSisiParent() => super.jumlahSisi();
}

void main() {
  final p = Persegi();

  print(p.jumlahSisi());        // 4
  print(p.jumlahSisiParent());  // 0  (versi parent)
  print(p.deskripsi());         // Bentuk dengan 4 sisi
}
```

Perhatikan baris terakhir: `deskripsi()` adalah milik parent, tapi memanggil `jumlahSisi()` — dan yang jalan adalah versi **child** (`4`). Inilah *virtual dispatch*: method dipilih berdasarkan object aslinya, bukan berdasarkan class tempat kode ditulis.

### Child constructor wajib memanggil constructor parent

Constructor **tidak diwariskan**. Kalau parent hanya punya constructor berparameter, child harus memanggilnya lewat `super(...)`:

```dart
class Karyawan {
  String nama;

  Karyawan(this.nama);
}

class Manajer extends Karyawan {
  int jumlahBawahan;

  Manajer(super.nama, this.jumlahBawahan);
}

void main() {
  final m = Manajer('Purwa', 5);
  print('${m.nama} membawahi ${m.jumlahBawahan} orang');
}
```

`Manajer(super.nama, ...)` adalah **super parameter** (Dart 2.17+): parameter `nama` langsung diteruskan ke constructor parent tanpa menulis initializer list. Bentuk panjangnya adalah `Manajer(String nama, this.jumlahBawahan) : super(nama);`.

Kalau parent punya constructor default (tanpa parameter), child tidak wajib menyebut `super()` — Dart memanggilnya otomatis.

Kalau parent tidak punya constructor default, lupa `super` menghasilkan:

```text
error - The superclass 'Karyawan' doesn't have a zero argument constructor.
        Try declaring a zero argument constructor in 'Karyawan', or declaring a
        constructor in 'Manajer' that invokes a different one.
```

> Constructor parent **selalu** berjalan lebih dulu, lalu initializer list child, lalu body child. Urutan ini penting kalau kamu menginisialisasi field yang bergantung pada field parent.

## 2.4 Class `Object`

Semua class di Dart — termasuk yang kamu tulis sendiri — otomatis turunan `Object` (kecuali `Null`). Artinya setiap object punya anggota berikut:

| Anggota          | Kegunaan                                              |
| ---------------- | ----------------------------------------------------- |
| `toString()`     | representasi teks (default `Instance of 'X'`)         |
| `==`             | perbandingan (default: identitas/alamat memori)       |
| `hashCode`       | angka unik untuk `HashSet`/`HashMap`                  |
| `runtimeType`    | tipe asli object saat runtime                          |
| `noSuchMethod()` | dipanggil kalau method tidak ditemukan                |

```dart
void main() {
  final daftar = <Object>['Purwa', 20, 3.5, true, [1, 2]];

  for (final item in daftar) {
    print('${item.runtimeType} -> $item');
  }
}
```

Output:

```text
String -> Purwa
int -> 20
double -> 3.5
bool -> true
List<int> -> [1, 2]
```

Karena `Object` adalah akar semua tipe, `List<Object>` bisa menampung apa saja. Ini berbeda dengan `List<dynamic>` yang mematikan pengecekan tipe pada saat compile (lihat bagian 2.6).

## 2.5 Polymorphism

Polymorphism berarti satu tipe parent bisa "berbentuk" banyak child, dan perilakunya menyesuaikan object aslinya:

```dart
class Karyawan {
  final String nama;

  Karyawan(this.nama);

  void kerja() => print('$nama bekerja');
}

class Manajer extends Karyawan {
  Manajer(super.nama);

  @override
  void kerja() => print('$nama mengatur strategi');
}

class Staf extends Karyawan {
  Staf(super.nama);

  @override
  void kerja() => print('$nama mengerjakan tugas harian');
}

void mulaiBekerja(List<Karyawan> tim) {
  for (final orang in tim) {
    orang.kerja(); // versi method mengikuti object aslinya
  }
}

void main() {
  final tim = <Karyawan>[
    Manajer('Purwa'),
    Staf('Budi'),
    Staf('Sinta'),
  ];

  mulaiBekerja(tim);
}
```

Output:

```text
Purwa mengatur strategi
Budi mengerjakan tugas harian
Sinta mengerjakan tugas harian
```

Tanpa polymorphism, `mulaiBekerja` harus berisi `if (orang is Manajer) ... else if (orang is Staf) ...` dan setiap penambahan tipe baru memaksa fungsi itu diubah. Dengan polymorphism, fungsi cukup tahu kontraknya (`Karyawan.kerja()`).

## 2.6 Type Check & Type Cast (lanjutan)

Dasar `is`, `is!`, dan `as` sudah dibahas di `fundamental-dart` (2.8.8). Di konteks inheritance ada dua tambahan penting.

**1. Cast dari parent ke child butuh pengecekan.** Variabel bertipe `Karyawan` bisa berisi `Manajer`, tapi untuk memakai anggota `Manajer` kamu harus cast — dan cast yang salah gagal saat runtime:

```dart
class Karyawan {
  final String nama;
  Karyawan(this.nama);
}

class Manajer extends Karyawan {
  Manajer(super.nama);

  void rapat() => print('$nama memimpin rapat');
}

void main() {
  final Karyawan k = Manajer('Purwa');

  if (k is Manajer) {
    k.rapat(); // aman, sudah dipromosikan jadi Manajer
  }

  // (Karyawan('Budi') as Manajer).rapat();
  // runtime error: type 'Karyawan' is not a subtype of type 'Manajer' in type cast
}
```

**2. Dart 3 punya *object pattern*.** Alih-alih `is` lalu `as`, isi field bisa langsung diikat memakai `case`:

```dart
class Karyawan {
  final String nama;
  Karyawan(this.nama);
}

class Manajer extends Karyawan {
  final int bawahan;
  Manajer(super.nama, this.bawahan);
}

void info(Karyawan k) {
  if (k case Manajer(:final bawahan)) {
    print('${k.nama} punya $bawahan bawahan');
  } else {
    print('${k.nama} bukan manajer');
  }
}

void main() {
  info(Manajer('Purwa', 5)); // Purwa punya 5 bawahan
  info(Karyawan('Budi'));    // Budi bukan manajer
}
```

Pola ini lebih ringkas dan tetap type-safe: `bawahan` hanya ada di dalam blok `if`, dan `k` otomatis dipromosikan menjadi `Manajer`. Pattern matching lengkap (switch, destructuring, guard) dibahas di Pertemuan 3.

## 2.7 Memecah Kode: `import`

Satu class besar tidak harus tinggal di file yang sama dengan `main()`. Class dipindah ke file sendiri, lalu diimpor:

```dart
// file: data/karyawan.dart
class Karyawan {
  final String nama;
  Karyawan(this.nama);

  void sapa() => print('Halo, saya $nama');
}
```

```dart
// file: main.dart
import 'data/karyawan.dart';

void main() {
  Karyawan('Purwa').sapa(); // Halo, saya Purwa
}
```

Aturan path:

| Posisi file pemakai          | Import yang benar              |
| ---------------------------- | ------------------------------ |
| `main.dart` (sebelah `data/`) | `import 'data/karyawan.dart';` |
| `bin/main.dart`              | `import '../data/karyawan.dart';` |
| Package lain                 | `import 'package:nama_pkg/...';` |

Tambahan yang sering dipakai:

```dart
// pilih salah satu sesuai kebutuhan
// import 'data/karyawan.dart' show Karyawan;   // hanya ambil Karyawan
// import 'data/karyawan.dart' hide Karyawan;   // ambil semua kecuali Karyawan
// import 'data/karyawan.dart' as data;         // beri prefix: data.Karyawan(...)
```

`show`/`hide`/`as` berguna saat dua library punya nama class yang sama.

## 2.8 Abstract Class dan Abstract Method

**Abstract class** adalah class yang tidak boleh diinstansiasi — dibuat hanya untuk diwarisi. **Abstract method** adalah method tanpa body yang wajib diimplementasikan child.

```dart
abstract class Bentuk {
  String get nama;          // abstract getter
  double hitungLuas();      // abstract method

  void tampilkan() {
    print('$nama dengan luas ${hitungLuas().toStringAsFixed(2)}');
  }
}

class Persegi extends Bentuk {
  final double sisi;

  Persegi(this.sisi);

  @override
  String get nama => 'Persegi';

  @override
  double hitungLuas() => sisi * sisi;
}

class Lingkaran extends Bentuk {
  final double jariJari;

  Lingkaran(this.jariJari);

  @override
  String get nama => 'Lingkaran';

  @override
  double hitungLuas() => 3.14159 * jariJari * jariJari;
}

void main() {
  for (final b in <Bentuk>[Persegi(4), Lingkaran(7)]) {
    b.tampilkan(); // Persegi dengan luas 16.00 / Lingkaran dengan luas 153.94
  }

  // Bentuk(); // Error: Abstract classes can't be instantiated.
}
```

Poin penting:

- Abstract class **boleh** punya field, constructor, dan method berisi (seperti `tampilkan()` di atas). Ini yang membedakannya dari interface murni.
- Child yang tidak mengimplementasikan semua abstract method menghasilkan error `missing concrete implementation`.
- Kalau child juga abstrak (`abstract class X extends Bentuk`), tidak perlu implementasi — tanggung jawabnya diteruskan ke cucunya.
- Class dengan satu abstract method saja otomatis `abstract` — tidak perlu menulis keyword `abstract`.
- `abstract class` dengan semua anggotanya abstrak = interface murni (lihat 2.10).

## 2.9 Enkapsulasi: `_`, Getter, dan Setter

Enkapsulasi = menyembunyikan detail internal, hanya membuka yang perlu. Di Dart hanya ada dua tingkat akses:

| Penulisan      | Terlihat dari                                  |
| -------------- | ---------------------------------------------- |
| `nama`         | semua file                                     |
| `_nama`        | hanya file/library tempat deklarasi itu berada |

Dart **tidak** punya `public`, `private`, atau `protected` seperti Java. Konvensi `_` sudah cukup karena satu file biasanya satu library.

```dart
class Rekening {
  final String pemilik;
  double _saldo;

  Rekening(this.pemilik, this._saldo);

  double get saldo => _saldo;

  void setor(double jumlah) {
    if (jumlah <= 0) throw ArgumentError('jumlah harus positif');
    _saldo += jumlah;
  }

  void tarik(double jumlah) {
    if (jumlah <= 0) throw ArgumentError('jumlah harus positif');
    if (jumlah > _saldo) throw StateError('saldo tidak cukup');
    _saldo -= jumlah;
  }
}

void main() {
  final r = Rekening('Purwa', 100000)
    ..setor(50000)
    ..tarik(30000);

  print('${r.pemilik}: ${r.saldo}'); // Purwa: 120000.0
}
```

Best practice getter/setter (dari pengalaman pemakaian di Dart, beda dengan Java/PHP):

- **Jangan** membuat getter/setter yang hanya meneruskan field (`int get x => _x;`). Kalau tidak ada logika, cukup field publik.
- Baru buat getter/setter kalau ada **validasi**, **perhitungan**, atau nama field privat yang perlu dilindungi.
- Getter untuk nilai turunan (`double get luas => _sisi * _sisi;`) lebih baik daripada menyimpan nilai yang harus selalu disinkronkan.

## 2.10 Interface dengan `implements`

Interface adalah **kontrak**: daftar anggota yang wajib dimiliki, tanpa peduli implementasinya. Di Dart **tidak ada** keyword `interface` — semua class bisa dipakai sebagai interface lewat `implements`.

```dart
abstract class Kendaraan {
  String get nama;
  int get jumlahRoda;
  void jalankan();
}

abstract class BerbahanBakar {
  String get jenisBahanBakar;
}

class Mobil implements Kendaraan, BerbahanBakar {
  @override
  final String nama;

  @override
  final String jenisBahanBakar;

  Mobil(this.nama, this.jenisBahanBakar);

  @override
  int get jumlahRoda => 4;

  @override
  void jalankan() => print('$nama berjalan dengan $jenisBahanBakar');
}

void main() {
  final m = Mobil('Avanza', 'bensin');
  print('${m.nama}: ${m.jumlahRoda} roda'); // Avanza: 4 roda
  m.jalankan();                             // Avanza berjalan dengan bensin
}
```

Beda `extends` dan `implements`:

| Aspek                        | `extends`                                  | `implements`                              |
| ---------------------------- | ------------------------------------------ | ----------------------------------------- |
| Mendapat implementasi parent | ✅ ya                                       | ❌ tidak — semua anggota wajib ditulis ulang |
| Jumlah induk                 | 1                                          | bebas (banyak)                            |
| Field parent                 | ikut diwarisi                              | harus dideklarasikan ulang child          |
| Kapan dipakai                | "adalah" + berbagi kode                     | "mampu berperan sebagai" (kontrak)        |

Catatan penting: `implements` **class konkret** ikut mewajibkan field-nya. Inilah sebabnya praktik terbaiknya adalah membuat interface dari `abstract class` yang hanya berisi signature:

```dart
abstract class Penyimpanan {
  void simpan(String key, String value);
  String? ambil(String key);
}

class PenyimpananMemori implements Penyimpanan {
  final Map<String, String> _data = {};

  @override
  void simpan(String key, String value) => _data[key] = value;

  @override
  String? ambil(String key) => _data[key];
}

void main() {
  final s = PenyimpananMemori()..simpan('nama', 'Purwa');
  print(s.ambil('nama'));    // Purwa
  print(s.ambil('alamat'));  // null
}
```

> Dart 3 menambahkan pengubah `interface class` dan `abstract interface class` untuk menyatakan niat secara eksplisit: class seperti itu **hanya boleh diimplementasikan**, tidak boleh di-extend. Detailnya di Pertemuan 3.

## 2.11 Mixin dengan `with`

Mixin adalah kumpulan field/method yang bisa **ditempelkan** ke class mana pun, tanpa ikatan pewarisan. Ini solusi untuk Dart yang tidak mendukung multiple inheritance:

```dart
mixin BisaDiputar {
  bool sedangDiputar = false;

  void play() {
    sedangDiputar = true;
    print('$runtimeType mulai diputar');
  }
}

mixin BisaDihentikan {
  void stop() {
    print('$runtimeType berhenti');
  }
}

class Video with BisaDiputar, BisaDihentikan {
  final String judul;
  Video(this.judul);
}

class Audio with BisaDiputar, BisaDihentikan {
  final String judul;
  Audio(this.judul);
}

void main() {
  final v = Video('Tutorial Dart')..play()..stop();
  final a = Audio('Podcast')..play();

  print('${v.judul} diputar: ${v.sedangDiputar}'); // Tutorial Dart diputar: true
  print('${a.judul} diputar: ${a.sedangDiputar}'); // Podcast diputar: true
}
```

Karakternya:

- Satu class boleh memakai **banyak** mixin (`with A, B, C`), dipisah koma.
- Mixin boleh punya **field** dan **method**, tapi **tidak boleh punya constructor** — karena mixin tidak berdiri sendiri.
- `runtimeType` di dalam mixin menunjuk class pemakainya (`Video`, `Audio`). Berguna untuk log.
- Urutan `with` berpengaruh kalau ada method bernama sama: yang paling kanan menang.

### Membatasi mixin dengan `on`

`on` menyatakan "mixin ini hanya boleh dipakai oleh turunan class X":

```dart
abstract class Media {
  String get judul;
}

mixin BisaDiputar on Media {
  void play() => print('$judul mulai diputar');
}

class Video extends Media with BisaDiputar {
  @override
  final String judul;
  Video(this.judul);
}

// class Salah with BisaDiputar {} // Error: 'Salah' can't be mixed in ...

void main() {
  Video('Tutorial Dart').play(); // Tutorial Dart mulai diputar
}
```

### Mixin vs Interface vs Abstract

| Kebutuhan                                        | Pakai                |
| ------------------------------------------------ | -------------------- |
| Berbagi **implementasi** ke banyak class tak sewaris | `mixin` + `with`  |
| Memaksa class lain **punya** method tertentu      | `implements`         |
| Jadi **dasar** dengan sebagian kode siap pakai    | `abstract class` + `extends` |

## Ringkasan Pertemuan 2

- `extends` mewarisi field & method; satu parent, banyak child.
- Override wajib signature sama dan sebaiknya memakai `@override`.
- `super.method()` memanggil versi parent; `super(...)`/`super.param` meneruskan ke constructor parent.
- Semua class turunan `Object` → punya `toString`, `==`, `hashCode`, `runtimeType`.
- Polymorphism: `List<Karyawan>` berisi turunan dan method mengikuti object aslinya.
- Cast parent → child butuh `is`; Dart 3 memungkinkan `if (x is T(:final field))`.
- `abstract class` tidak bisa diinstansiasi; abstract method wajib diimplementasikan child.
- `_` = private per file; getter/setter hanya dibuat kalau ada logika.
- `implements` = kontrak (boleh banyak), `extends` = warisan implementasi (hanya satu).
- `mixin` + `with` berbagi perilaku tanpa pewarisan; `on` membatasi pemakainya.

---

## Praktik

Latihan untuk pertemuan ini ada di folder lab:

👉 [`../lab/02-inheritance/`](../lab/02-inheritance/README.md)

Folder lab berisi:

- `README.md` — brief latihan dan checklist progres.
- `exercises/` — latihan kecil (extends, override, super, abstract, interface, mixin).
- `sistem_karyawan.dart` — Project 2 (Sistem Karyawan, polymorphism + interface).
- `solusi/` — jawaban referensi (buka setelah mencoba).
