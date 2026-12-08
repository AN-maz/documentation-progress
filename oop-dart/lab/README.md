# 🧪 Lab — Dart OOP

Semua kode yang kamu tulis sendiri ada di folder ini.

## Aturan Lab

1. **Satu folder per pertemuan**: `NN-nama-topik/`. Nomornya sama dengan nomor pertemuan di materi.
2. **Teori ada di `materi/`**, latihan ada di sini.
3. **Brief latihan di `README.md` tiap folder** — isi checklist `- [ ]` sebagai penanda progres.
4. **Jawaban referensi di `solusi/`** — jangan dibuka sebelum mencoba sendiri.
5. **Project besar di `projects/`** — capstone lintas pertemuan.

## Peta Folder

```
lab/
├── 01-class-object/        # Pertemuan 1 — Class & Object
│   ├── README.md
│   ├── profil_mahasiswa.dart
│   ├── exercises/
│   └── solusi/
├── 02-inheritance/         # Pertemuan 2 — Inheritance, Abstract, Interface & Mixin
│   ├── README.md
│   ├── sistem_karyawan.dart
│   ├── exercises/
│   └── solusi/
├── 03-advanced-oop/        # Pertemuan 3 — Advanced OOP & Dart Modern
│   ├── README.md
│   ├── toko_daring.dart
│   ├── exercises/
│   └── solusi/
└── projects/               # capstone lintas pertemuan
```

## Menjalankan Kode

Dari root `oop-dart/`:

```bash
dart run lab/01-class-object/profil_mahasiswa.dart
```

Atau jalankan semua file di satu folder:

```bash
for f in lab/01-class-object/exercises/*.dart; do echo "== $f"; dart run "$f"; done
```

## Progress

| Pertemuan | Topik | Materi | Latihan |
| --------- | ----- | ------ | ------- |
| 1 | Class & Object | ✅ | [ ] |
| 2 | Inheritance, Abstract, Interface & Mixin | ✅ | [ ] |
| 3 | Advanced OOP & Dart Modern | ✅ | [ ] |
| — | 🚀 Projects (capstone) | — | [ ] |
