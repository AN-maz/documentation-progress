// Solusi Project 1 — Profil Mahasiswa

double _validasiIpk(double nilai) {
  if (nilai < 0 || nilai > 4) {
    throw ArgumentError('IPK harus di antara 0.0 dan 4.0');
  }
  return nilai;
}

class Mahasiswa {
  final String nim;
  final String nama;
  int umur;
  double _ipk;

  Mahasiswa(this.nim, this.nama, {this.umur = 18, double ipk = 0})
      : _ipk = _validasiIpk(ipk);

  double get ipk => _ipk;

  set ipk(double value) => _ipk = _validasiIpk(value);

  String get predikat {
    if (_ipk >= 3.5) return 'A';
    if (_ipk >= 3.0) return 'B';
    if (_ipk >= 2.0) return 'C';
    return 'D';
  }

  bool get lulus => _ipk >= 2.0;

  String ringkasan() {
    final status = lulus ? 'LULUS' : 'BELUM LULUS';
    return '$nim | $nama | $umur th | IPK ${_ipk.toStringAsFixed(2)} '
        '($predikat) | $status';
  }

  @override
  String toString() => 'Mahasiswa($nim, $nama, ipk: $_ipk)';
}

void main() {
  print('=== PROFIL MAHASISWA ===');

  final a = Mahasiswa('2024001', 'Purwa');
  final b = Mahasiswa('2024002', 'Budi', umur: 21, ipk: 3.75)..umur = 22;
  final c = Mahasiswa('2024003', 'Sinta', ipk: 1.9);

  final semua = [a, b, c];
  for (final m in semua) {
    print(m.ringkasan());
  }

  final jumlahLulus = semua.where((m) => m.lulus).length;
  print('Lulus: $jumlahLulus dari ${semua.length} mahasiswa');

  try {
    c.ipk = 5.0;
  } on ArgumentError catch (e) {
    print('gagal set IPK: ${e.message}');
  }

  print(a);
}
