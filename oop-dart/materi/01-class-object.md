# 📘 Pertemuan 1 — OOP: Class & Object

Dart OOP · Beginner Level

## Tujuan Pembelajaran

Setelah selesai memenuhi pertemuan ini, kamu diharapkan mampu:

- Menjelaskan bedanya program prosedural dan object-oriented.
- Membuat `class` sebagai cetakan dan `object` sebagai hasil cetaknya.
- Mendeklarasikan `field` (data) dan `method` (perilaku) di dalam class.
- Menulis berbagai bentuk `constructor`: default, berparameter, named, dan dengan initializer list.
- Memakai `this` dan *initializing formal* agar constructor ringkas.
- Membedakan field mutable, `final`, `late`, dan `const`.
- Membuat `getter`/`setter` dan menjelaskan peran `_` (private).
- Meng-override `toString()` agar object enak dicetak.
- Memakai cascade `..` untuk merangkai perubahan pada satu object.

> 📌 Prasyarat: materi `fundamental-dart` (Pertemuan 1–5). Kamu harus sudah nyaman dengan variabel, tipe data, fungsi, parameter, dan koleksi.

## 1.1 Kenapa OOP?

Sejauh ini data dan perilaku ditulis terpisah. Contoh versi prosedural:

```dart
void main() {
  final Map<String, dynamic> mhs = {
    'nama': 'Purwa',
    'umur': 20,
    'ipk': 3.5,
  };

  print('${mhs['nama']} - umur ${mhs['umur']} - IPK ${mhs['ipk']}');
}
```

Cara ini jalan, tapi ada tiga masalah yang makin terasa saat program membesar:

1. **Tidak ada kontrak.** Tidak ada yang mencegah `mhs['umur'] = 'dua puluh'` atau salah ketik `mhs['umurx']`.
2. **Data dan perilaku terpisah.** Fungsi yang mengolah mahasiswa harus ditaruh di tempat lain, jauh dari datanya.
3. **Tidak bisa menambah perilaku.** Tidak ada "tempat resmi" untuk menaruh `hitungPredikat()` milik mahasiswa.

OOP menjawabnya dengan satu ide: **bungkus data dan perilaku yang berhubungan ke dalam satu tipe baru**.

| Istilah       | Arti                                                                 |
| ------------- | -------------------------------------------------------------------- |
| `class`       | Cetakan/blueprint: mendefinisikan field dan method.                  |
| `object`      | Hasil cetakan (`instance`) yang benar-benar ada di memori.           |
| `field`       | Variabel yang dimiliki object (state/data).                          |
| `method`      | Fungsi yang dimiliki object (perilaku).                              |
| `constructor` | Prosedur khusus untuk membuat object dari class.                     |

Analogi: `class` seperti cetakan kue, `object` seperti kue yang sudah jadi. Satu cetakan bisa menghasilkan banyak kue, dan tiap kue bisa punya topping berbeda.

## 1.2 Class dan Object

### Mendeklarasikan class dan membuat object

```dart
class Mahasiswa {
  String nama = '';
  int umur = 0;
}

void main() {
  final Mahasiswa mhs = Mahasiswa();

  mhs.nama = 'Purwa';
  mhs.umur = 20;

  print('${mhs.nama} (${mhs.umur} tahun)');
}
```

`class` ditulis di luar `main()` (top-level), lengkap dengan nama berawalan **huruf besar** (`UpperCamelCase`).

Output:

```text
Purwa (20 tahun)
```

Beberapa catatan:

- `Mahasiswa()` memanggil **constructor** — di sini constructor default yang dibuat otomatis oleh Dart.
- Keyword `new` **tidak wajib** di Dart (`new Mahasiswa()` sah, tapi jarang dipakai dan akan ditandai linter).
- Tanda `.` dipakai untuk mengakses field: `mhs.nama`.
- Nama variabel object sebaiknya `lowerCamelCase` (`mhs`, `mahasiswaA`, `budi`).

### Setiap object punya state sendiri

```dart
class Mahasiswa {
  String nama = '';
  int umur = 0;
}

void main() {
  final a = Mahasiswa()
    ..nama = 'Purwa'
    ..umur = 20;

  final b = Mahasiswa()
    ..nama = 'Budi'
    ..umur = 22;

  print('${a.nama} - ${a.umur}'); // Purwa - 20
  print('${b.nama} - ${b.umur}'); // Budi - 22
}
```

Mengubah `a.nama` **tidak** mengubah `b.nama`, karena keduanya object berbeda hasil dari class yang sama.

### Field dan method

Method adalah fungsi di dalam class. Di dalam method, field bisa dipakai langsung tanpa `this.`:

```dart
class Mahasiswa {
  String nama = '';
  int umur = 0;

  void perkenalan() {
    print('Halo, namaku $nama, umurku $umur tahun');
  }

  String status() {
    return umur >= 18 ? 'dewasa' : 'belum dewasa';
  }
}

void main() {
  final mhs = Mahasiswa()
    ..nama = 'Purwa'
    ..umur = 20;

  mhs.perkenalan();                  // Halo, namaku Purwa, umurku 20 tahun
  print('Status: ${mhs.status()}');  // Status: dewasa
}
```

### `this` — merujuk object yang sedang dipakai

`this` adalah referensi ke object itu sendiri. Wajib dipakai kalau nama parameter **bertabrakan** dengan nama field:

```dart
class Mahasiswa {
  String nama = '';
  int umur = 0;

  Mahasiswa(String nama, int umur) {
    this.nama = nama; // kiri = field, kanan = parameter
    this.umur = umur;
  }

  void gantiNama(String nama) {
    this.nama = nama;
  }
}

void main() {
  final mhs = Mahasiswa('Purwa', 20)..gantiNama('Andrian');
  print('${mhs.nama} ${mhs.umur}'); // Andrian 20
}
```

Tanpa `this.`, **tidak ada error** — dan itu justru berbahaya. Perhatikan contoh yang salah ini:

```dart
class Salah {
  String nama = '';
  int umur = 0;

  Salah(String nama, int umur) {
    nama = nama; // lupa this. -> yang diisi parameter itu sendiri
    umur = umur;
  }
}

void main() {
  final s = Salah('Purwa', 20);
  print('[${s.nama}] [${s.umur}]'); // [] [0]  <- field tidak pernah terisi
}
```

Program berjalan normal tanpa pesan error, tapi datanya kosong. Inilah alasan `this.` (atau initializing formal `this.nama`) selalu dipakai di constructor.

### Kenapa field non-nullable tidak boleh diisi di body saja?

Dart mewajibkan field non-nullable sudah terisi lewat **nilai awal**, **initializing formal**, atau **initializer list**. Assignment di body constructor tidak dihitung, karena body bisa saja berisi `if` atau `throw`:

```text
error - Non-nullable instance field 'nama' must be initialized.
        Try adding an initializer expression, or add a field initializer
        in this constructor, or mark it 'late'.
```

Jadi kalau field tidak punya nilai awal, isi lewat constructor — bukan di body.

## 1.3 Constructor

`constructor` adalah method khusus yang dijalankan **sekali** saat object dibuat. Namanya sama dengan nama class dan tidak punya tipe return.

### Constructor default

Kalau kamu tidak menulis constructor, Dart membuatkan satu tanpa parameter:

```dart
class Titik {
  double x = 0;
  double y = 0;
}

void main() {
  final t = Titik();
  print('${t.x}, ${t.y}'); // 0.0, 0.0
}
```

Begitu kamu menulis constructor sendiri, constructor default itu **hilang**. Artinya `Titik()` tidak bisa dipanggil lagi kalau satu-satunya constructor yang ada meminta parameter.

### Constructor berparameter + initializing formal

Cara paling umum — `this.namaField` langsung di daftar parameter:

```dart
class Mahasiswa {
  String nama;
  int umur;

  Mahasiswa(this.nama, this.umur);
}

void main() {
  final mhs = Mahasiswa('Purwa', 20);
  print('${mhs.nama} - ${mhs.umur}'); // Purwa - 20
}
```

`Mahasiswa(this.nama, this.umur)` adalah singkatan dari `Mahasiswa(String nama, int umur) { this.nama = nama; this.umur = umur; }`. Bentuk `this.nama` di daftar parameter disebut **initializing formal**, dan inilah yang paling sering dipakai di kode Dart.

### Constructor dengan parameter named dan default

```dart
class Mahasiswa {
  String nama;
  int umur;

  Mahasiswa({required this.nama, this.umur = 18});
}

void main() {
  final a = Mahasiswa(nama: 'Purwa');
  final b = Mahasiswa(nama: 'Budi', umur: 22);

  print('${a.nama} ${a.umur}'); // Purwa 18
  print('${b.nama} ${b.umur}'); // Budi 22
}
```

Aturan `required`, optional `[ ]`, dan named `{ }` sama persis dengan yang kamu pelajari di materi fungsi — constructor hanyalah fungsi.

### Named constructor

Satu class boleh punya banyak constructor selama namanya berbeda. Named constructor ditulis `NamaClass.namaConstructor`:

```dart
class Mahasiswa {
  String nama;
  int umur;

  Mahasiswa(this.nama, this.umur);

  // constructor alternatif: selalu nama 'Anonim'
  Mahasiswa.anonim(this.umur) : nama = 'Anonim';

  // constructor dari data JSON
  Mahasiswa.fromJson(Map<String, dynamic> json)
      : nama = json['nama'] as String,
        umur = json['umur'] as int;
}

void main() {
  final a = Mahasiswa('Purwa', 20);
  final b = Mahasiswa.anonim(19);
  final c = Mahasiswa.fromJson({'nama': 'Sinta', 'umur': 21});

  print('${a.nama} ${a.umur}');  // Purwa 20
  print('${b.nama} ${b.umur}');  // Anonim 19
  print('${c.nama} ${c.umur}');  // Sinta 21
}
```

### Initializer list — inisialisasi sebelum body

Tanda `:` setelah daftar parameter adalah **initializer list**. Bagian ini berjalan **sebelum** body constructor dan di sinilah field `final` wajib diisi:

```dart
import 'dart:math' as math;

class Lingkaran {
  final double jariJari;
  final double luas;

  Lingkaran(this.jariJari) : luas = math.pi * jariJari * jariJari;
}

void main() {
  final l = Lingkaran(7);
  print(l.luas.toStringAsFixed(2)); // 153.94
}
```

Kenapa tidak dihitung di body saja? Karena `luas` bertipe `final`: nilainya harus sudah ditetapkan saat object selesai dibuat, dan initializer list adalah tempat resminya.

### Constructor dengan body

Body `{ ... }` dipakai kalau ada logika yang perlu dijalankan, misalnya validasi:

```dart
class Suhu {
  double celsius;

  Suhu(this.celsius) {
    if (celsius < -273.15) {
      throw ArgumentError('suhu di bawah nol mutlak');
    }
  }
}
```

## 1.4 Ragam Field

### Field dengan nilai awal

```dart
class Konfigurasi {
  String host = 'localhost';
  int port = 8080;
  bool debug = false;
}
```

Nilai awal ini dipakai kalau constructor tidak menimpanya.

### Field non-nullable wajib diisi

Karena Dart memakai null safety, field non-nullable **tidak boleh** dibiarkan kosong. Dua pilihan yang sah:

```dart
class Produk {
  // 1. diberi nilai awal
  int stok = 0;

  // 2. wajib lewat constructor
  final String nama;

  Produk(this.nama);
}
```

Kalau kamu menulis `String nama;` tanpa nilai awal dan tanpa constructor, compiler langsung menolak:

```text
Error: Field 'nama' should be initialized because its type 'String' doesn't allow null.
```

### Field nullable

Kalau memang boleh kosong, tandai dengan `?`:

```dart
class User {
  final String username;
  String? email;      // boleh null
  DateTime? loginTerakhir;

  User(this.username, {this.email});
}

void main() {
  final u = User('purwa');
  print(u.email ?? 'belum diisi'); // belum diisi
}
```

### Field `late`

`late` berguna kalau nilainya baru tersedia setelah object dibuat — misalnya diambil dari database atau dihitung belakangan:

```dart
class Sesi {
  final String token;
  late DateTime waktuMulai;

  Sesi(this.token);

  void mulai() {
    waktuMulai = DateTime.now();
    print('sesi $token mulai pada $waktuMulai');
  }
}

void main() {
  Sesi('abc123').mulai();
}
```

Tanpa `late`, `DateTime waktuMulai;` akan ditolak karena belum ada nilai saat object dibuat.

### `const` constructor

Kalau semua field `final` dan nilainya bisa ditentukan saat compile, constructor bisa dijadikan `const`. Hasilnya object yang **immutable** dan bisa dipakai sebagai konstanta:

```dart
class Titik {
  final double x;
  final double y;

  const Titik(this.x, this.y);

  @override
  String toString() => 'Titik($x, $y)';
}

void main() {
  const asal = Titik(0, 0);
  const jauh = Titik(3, 4);

  print(asal);                 // Titik(0.0, 0.0)
  print(asal == jauh);         // false — object berbeda (lihat materi 3)

  // const a = Titik(0, 0) dan const b = Titik(0, 0) adalah object yang SAMA (canonicalized)
}
```

Manfaat `const` constructor: `const` object di-*canonicalize* — dua `Titik(0, 0)` const hanya memakai satu slot memori. Ini alasan widget Flutter selalu `const`.

## 1.5 Getter dan Setter

Getter/setter adalah method yang **diakses seperti field**. Dipakai untuk mengontrol akses ke data — misalnya menambah validasi atau menghitung nilai turunan.

```dart
class Persegi {
  double _sisi;

  Persegi(this._sisi);

  double get sisi => _sisi;

  set sisi(double value) {
    if (value <= 0) {
      throw ArgumentError('sisi harus lebih dari 0');
    }
    _sisi = value;
  }

  double get luas => _sisi * _sisi;

  double get keliling => 4 * _sisi;
}

void main() {
  final p = Persegi(5);

  print(p.luas);      // 25.0 — getter dipanggil tanpa ()
  print(p.keliling);  // 20.0

  p.sisi = 10;        // setter dipanggil seperti assignment biasa
  print(p.luas);      // 100.0

  // p.sisi = -1;     // ArgumentError: sisi harus lebih dari 0
}
```

Poin penting:

- **Getter** ditulis `tipe get nama => ekspresi;` dan dipanggil `objek.nama` — **tanpa** tanda kurung.
- **Setter** ditulis `set nama(tipe value) { ... }` dan dipanggil dengan `objek.nama = nilai`.
- Getter `luas` dan `keliling` **tidak** menyimpan data; nilainya dihitung setiap kali diakses (computed property).

### `_` artinya private

Nama yang diawali garis bawah (`_sisi`) bersifat **private terhadap library** (file). Kode di file lain tidak bisa mengakses `p._sisi` — hanya `p.sisi` lewat getter/setter.

```dart
// file lain: tidak bisa
// print(p._sisi); // Error: '_sisi' isn't defined
```

Dart tidak punya keyword `private`. Konvensi `_` ini yang dipakai, dan aturannya ditegakkan compiler.

## 1.6 Override `toString()`

Kalau object dicetak dengan `print()`, yang tampil adalah hasil `toString()`. Secara default isinya `Instance of 'Mahasiswa'` — tidak berguna. Override dengan `@override`:

```dart
class Mahasiswa {
  final String nama;
  final int umur;

  Mahasiswa(this.nama, this.umur);

  @override
  String toString() => 'Mahasiswa(nama: $nama, umur: $umur)';
}

void main() {
  final mhs = Mahasiswa('Purwa', 20);

  print(mhs);              // Mahasiswa(nama: Purwa, umur: 20)
  print('$mhs');           // sama, karena interpolasi memakai toString()
  print('Data: ${[mhs]}'); // Data: [Mahasiswa(nama: Purwa, umur: 20)]
}
```

Perhatikan baris terakhir: karena `toString()` sudah di-override, isi `List` juga ikut tercetak rapi. Ini alasan `toString()` hampir selalu ditulis di class yang datanya sering di-log.

> `@override` menandai bahwa method ini menimpa method dari class induk (`Object`). Konsep inheritance dibahas di Pertemuan 2.

## 1.7 Cascade Notation `..`

Cascade memungkinkan beberapa operasi pada **satu object** tanpa mengulang nama variabelnya:

```dart
class Mahasiswa {
  final String nama;
  int umur;
  String jurusan = '';

  Mahasiswa(this.nama, this.umur);

  @override
  String toString() => 'Mahasiswa($nama, $umur, $jurusan)';
}

void main() {
  final mhs = Mahasiswa('Purwa', 20)
    ..umur = 21
    ..jurusan = 'Informatika';

  print(mhs); // Mahasiswa(Purwa, 21, Informatika)

  // cascade juga bisa dipakai untuk memanggil method
  final daftar = <String>[]
    ..add('apel')
    ..add('jeruk');

  print(daftar); // [apel, jeruk]
}
```

Beda `..` dan `.`: dengan `..`, nilai yang dikembalikan adalah object aslinya, bukan hasil operasi terakhir. Jadi `..` bisa dirangkai terus.

## 1.8 Troubleshooting Dasar

| Pesan error                                                        | Penyebab                                        | Solusi                                                       |
| ------------------------------------------------------------------ | ----------------------------------------------- | ------------------------------------------------------------ |
| `Field 'x' should be initialized because its type 'String' doesn't allow null` | field non-nullable tanpa nilai awal             | beri nilai awal, isi lewat constructor, atau ubah jadi `String?` |
| `The named parameter 'nama' isn't defined`                          | nama parameter tidak cocok dengan constructor   | cek ejaan; kalau constructor memakai named, wajib `nama:`    |
| `Too many positional arguments`                                     | argumen lebih banyak dari parameter             | sesuaikan urutan dan jumlah argumen                          |
| `The argument type 'int' can't be assigned to the parameter type 'double'` | tipe argumen tidak cocok                 | pakai `20.0` atau `20.toDouble()`                            |
| `'_sisi' isn't defined`                                             | mengakses field private dari file lain          | pakai getter/setter publik                                   |
| `Instance of 'Mahasiswa'` tercetak di layar                         | `toString()` belum di-override                  | tambahkan `@override String toString()`                      |
| `Null check operator used on a null value`                          | memakai `!` pada field yang ternyata null       | cek dengan `if`/`??`, atau jadikan field `late`              |

## Ringkasan Pertemuan 1

- `class` = cetakan (field + method), `object` = instance hasil `NamaClass()`.
- Method boleh memakai field langsung; `this` dipakai saat nama parameter menabrak nama field.
- `Mahasiswa(this.nama, this.umur)` adalah cara terpendek menulis constructor berparameter.
- Named constructor (`Mahasiswa.fromJson(...)`) memberi alternatif cara membuat object.
- Initializer list (`: field = nilai`) berjalan sebelum body dan wajib untuk field `final`.
- Field non-nullable harus punya nilai awal atau diisi constructor; kalau belum bisa, pakai `late`.
- `const` constructor menghasilkan object immutable yang di-canonicalize.
- Getter/setter mengontrol akses field; `_` membuat anggota private terhadap library.
- Override `toString()` supaya object enak dibaca saat di-log.
- Cascade `..` merangkai beberapa operasi pada satu object.

---

## Praktik

Latihan untuk pertemuan ini ada di folder lab:

👉 [`../lab/01-class-object/`](../lab/01-class-object/README.md)

Folder lab berisi:

- `README.md` — brief latihan dan checklist progres.
- `exercises/` — latihan kecil per submateri (class & object, constructor, field, getter/setter, toString & cascade).
- `profil_mahasiswa.dart` — Project 1 (Profil Mahasiswa, class + validasi).
- `solusi/` — jawaban referensi (buka setelah mencoba).
