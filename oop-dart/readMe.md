# 📘 Dart OOP

Modul lanjutan setelah **Dart Fundamentals**: memakai bahasa Dart untuk membangun model data yang rapi, aman, dan mudah dikembangkan.

> 🗂️ Index sub-materi: dokumen ini · 📖 Teori: [`materi/`](materi/) · 🧪 Latihan: [`lab/`](lab/)

## Kenapa modul terpisah?

Di `fundamental-dart` kamu belajar **sintaks**: variabel, kondisi, perulangan, fungsi, koleksi. Semua kode masih berupa script yang jalan dari atas ke bawah.

OOP mengubah cara menyusun program: data dan perilaku dibungkus jadi **object**, kontrak dinyatakan lewat **interface**, dan perilaku yang sama bisa dipakai ulang lewat **inheritance** dan **mixin**. Inilah dasar sebelum masuk Flutter — widget, state, service, dan model di Flutter semuanya class.

## Prasyarat

- `fundamental-dart` Pertemuan 1–5 (variabel & tipe data, kondisi & perulangan, fungsi & parameter, koleksi).
- Dart SDK 3.5+ (`dart --version`). Modul ini memakai fitur Dart 3: `sealed`, pattern matching, class modifier.

## Cara Pakai

```bash
cd oop-dart
dart pub get                              # sekali saja
dart run lab/01-class-object/profil_mahasiswa.dart
dart analyze                              # cek seluruh kode
```

Alur per pertemuan:

1. Baca `materi/NN-*.md` sampai bagian **Praktik**.
2. Buka `lab/NN-*/README.md` — brief + checklist ada di sana.
3. Kerjakan `exercises/` dulu (kecil, per topik), lalu project pertemuannya.
4. Jalankan dan pastikan output sesuai contoh, lalu centang checklist.
5. Bandingkan dengan `solusi/` **setelah** mencoba.

---

## 📍 Pertemuan 1: Class & Object

> 📖 Materi: [`materi/01-class-object.md`](materi/01-class-object.md) · 🧪 Latihan: [`lab/01-class-object/`](lab/01-class-object/README.md) · ✅ Materi tersedia

- **1.1** Kenapa OOP? (prosedural vs object-oriented, istilah class/object/field/method)
- **1.2** Class dan Object (`UpperCamelCase`, `new` tidak wajib, `this`)
- **1.3** Constructor (default, berparameter, initializing formal, named, initializer list)
- **1.4** Ragam Field (nilai awal, non-nullable, nullable, `late`, `const` constructor)
- **1.5** Getter dan Setter (computed property, `_` private per library)
- **1.6** Override `toString()`
- **1.7** Cascade Notation `..`
- **1.8** Troubleshooting Dasar

---

## 📍 Pertemuan 2: Inheritance, Abstract, Interface & Mixin

> 📖 Materi: [`materi/02-inheritance.md`](materi/02-inheritance.md) · 🧪 Latihan: [`lab/02-inheritance/`](lab/02-inheritance/README.md) · ✅ Materi tersedia

- **2.1** Inheritance dengan `extends`
- **2.2** Method Overriding (dan field overriding)
- **2.3** `super` dan Super Constructor (super parameter, urutan inisialisasi)
- **2.4** Class `Object` (`toString`, `==`, `hashCode`, `runtimeType`)
- **2.5** Polymorphism
- **2.6** Type Check & Type Cast (lanjutan: object pattern `case`)
- **2.7** Memecah Kode: `import` (`show`, `hide`, `as`)
- **2.8** Abstract Class dan Abstract Method
- **2.9** Enkapsulasi: `_`, Getter, dan Setter
- **2.10** Interface dengan `implements` (multiple interface)
- **2.11** Mixin dengan `with` (dan pembatas `on`)

---

## 📍 Pertemuan 3: Advanced OOP & Dart Modern

> 📖 Materi: [`materi/03-advanced-oop.md`](materi/03-advanced-oop.md) · 🧪 Latihan: [`lab/03-advanced-oop/`](lab/03-advanced-oop/README.md) · ✅ Materi tersedia

- **3.1** Extension Method
- **3.2** Operator Overloading
- **3.3** Constructor Lanjutan (redirecting, `const` + `identical`, `factory`)
- **3.4** Kontrak `toString`, `==`, dan `hashCode`
- **3.5** Callable Class (`call`)
- **3.6** `typedef` (alias fungsi & class)
- **3.7** `static` — Anggota Milik Class
- **3.8** `enum` — Termasuk Enhanced Enum
- **3.9** Exception: Membuat dan Menangani Error (`try`/`on`/`catch`/`finally`/`rethrow`)
- **3.10** `noSuchMethod` — Jalur Terakhir
- **3.11** Class Modifier Dart 3 (`sealed`, `base`, `final`, `interface`, `mixin class`)
- **3.12** Pattern Matching pada `sealed class`
- **3.13** Generic Class (`class Kotak<T>`)
- **3.14** Extension Type (Dart 3.3)

---

## 📊 Progres

| Pertemuan | Topik | Materi | Latihan |
| --------- | ----- | ------ | ------- |
| 1 | Class & Object | ✅ [lihat](materi/01-class-object.md) | [ ] [kerjakan](lab/01-class-object/README.md) |
| 2 | Inheritance, Abstract, Interface & Mixin | ✅ [lihat](materi/02-inheritance.md) | [ ] [kerjakan](lab/02-inheritance/README.md) |
| 3 | Advanced OOP & Dart Modern | ✅ [lihat](materi/03-advanced-oop.md) | [ ] [kerjakan](lab/03-advanced-oop/README.md) |
| — | 🚀 Projects (capstone) | — | [ ] [brief](lab/projects/README.md) |

## Referensi

- Video kelas: **TUTORIAL DART OOP (Bahasa Indonesia)** — Programmer Zaman Now (Eko Kurniawan Khannedy). Materi 1–3 mengikuti urutan videonya, ditambah fitur Dart 3 yang belum ada saat video dibuat (`sealed`, pattern matching, class modifier, extension type, generic).
- Dokumentasi resmi: [dart.dev/language/classes](https://dart.dev/language/classes), [dart.dev/language/modifier-reference](https://dart.dev/language/modifier-reference), [dart.dev/language/patterns](https://dart.dev/language/patterns).
- Materi dasar: [`../fundamental-dart/`](../fundamental-dart/readMe.md).

## Konvensi

- **Materi**: sub-materi bernomor `1.1`, `1.2`, …; penutup `## Ringkasan` + `## Praktik`.
- **Kode**: `lowerCamelCase` (variabel/fungsi), `UpperCamelCase` (class/enum), `_` untuk private, 2 spasi indent, `dart format` sebagai jaring pengaman.
- **Nama file Dart**: `snake_case.dart` (mis. `sistem_karyawan.dart`).
- **Lab**: folder `NN-nama-topik`, tiap folder punya `README.md`, `exercises/`, dan `solusi/`.
