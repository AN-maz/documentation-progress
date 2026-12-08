// Solusi Project 2 — Sistem Karyawan

abstract class Karyawan {
  final String id;
  final String nama;

  Karyawan(this.id, this.nama);

  String get jabatan;

  double hitungGaji();

  @override
  String toString() =>
      '$id | $jabatan | $nama | Rp${hitungGaji().toStringAsFixed(0)}';
}

abstract class BisaNaikPangkat {
  void naikPangkat();
}

mixin BisaLembur {
  double tarifLemburPerJam = 50000;

  double hitungLembur(int jam) => tarifLemburPerJam * jam;
}

class KaryawanTetap extends Karyawan
    with BisaLembur
    implements BisaNaikPangkat {
  double gajiPokok;
  double tunjangan = 1500000;

  String _jabatan = 'Staf';

  KaryawanTetap(super.id, super.nama, this.gajiPokok);

  @override
  String get jabatan => _jabatan;

  @override
  double hitungGaji() => gajiPokok + tunjangan;

  @override
  void naikPangkat() {
    _jabatan = _jabatan == 'Staf' ? 'Senior Staf' : 'Manajer';
    gajiPokok *= 1.2;
  }

  @override
  String toString() => '${super.toString()} (tetap)';
}

class KaryawanKontrak extends Karyawan {
  final double tarifHarian;
  final int hariKerja;

  KaryawanKontrak(super.id, super.nama, this.tarifHarian, this.hariKerja);

  @override
  String get jabatan => 'Kontrak';

  @override
  double hitungGaji() => tarifHarian * hariKerja;
}

class KaryawanMagang extends Karyawan {
  final double uangSaku;

  KaryawanMagang(super.id, super.nama, this.uangSaku);

  @override
  String get jabatan => 'Magang';

  @override
  double hitungGaji() => uangSaku;
}

void main() {
  print('=== SISTEM KARYAWAN ===');

  final purwa = KaryawanTetap('K01', 'Purwa', 8000000);
  final sinta = KaryawanTetap('K02', 'Sinta', 9500000)..naikPangkat();

  final tim = <Karyawan>[
    purwa,
    sinta,
    KaryawanKontrak('K03', 'Budi', 350000, 20),
    KaryawanMagang('K04', 'Rizky', 2000000),
  ];

  print('');
  print('--- DAFTAR KARYAWAN ---');
  for (final k in tim) {
    print(k);
  }

  final total = tim.fold<double>(0, (jumlah, k) => jumlah + k.hitungGaji());
  final tertinggi =
      tim.reduce((a, b) => a.hitungGaji() >= b.hitungGaji() ? a : b);

  print('');
  print('Total gaji   : Rp${total.toStringAsFixed(0)}');
  print('Gaji tertinggi: ${tertinggi.nama} '
      '(Rp${tertinggi.hitungGaji().toStringAsFixed(0)})');

  print('');
  print('Lembur ${purwa.nama} 3 jam: '
      'Rp${purwa.hitungLembur(3).toStringAsFixed(0)}');

  final perJabatan = <String, int>{};
  for (final k in tim) {
    perJabatan.update(k.jabatan, (v) => v + 1, ifAbsent: () => 1);
  }

  print('');
  print('--- JUMLAH PER JABATAN ---');
  perJabatan.forEach((jabatan, jumlah) => print('$jabatan: $jumlah'));
}
