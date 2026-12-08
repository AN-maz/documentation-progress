// Solusi Project 3 — Toko Daring

typedef Notifikasi = void Function(String pesan);

extension RupiahFormat on int {
  String get rupiah {
    final teks = toString();
    final buffer = StringBuffer();
    for (var i = 0; i < teks.length; i++) {
      final sisa = teks.length - i;
      buffer.write(teks[i]);
      if (sisa > 1 && sisa % 3 == 1) buffer.write('.');
    }
    return 'Rp$buffer';
  }
}

enum MetodeBayar {
  transfer('Transfer Bank', 0),
  ewallet('E-Wallet', 2500),
  cod('COD', 5000);

  const MetodeBayar(this.label, this.biayaAdmin);

  final String label;
  final int biayaAdmin;
}

sealed class Pembayaran {
  const Pembayaran(this.metode);

  final MetodeBayar metode;

  int get biayaAdmin => metode.biayaAdmin;

  String get ringkasan;
}

final class PembayaranTransfer extends Pembayaran {
  final String bank;

  const PembayaranTransfer(this.bank) : super(MetodeBayar.transfer);

  @override
  String get ringkasan => 'Transfer via $bank';
}

final class PembayaranEwallet extends Pembayaran {
  final String provider;

  const PembayaranEwallet(this.provider) : super(MetodeBayar.ewallet);

  @override
  String get ringkasan => 'E-Wallet $provider';
}

final class PembayaranCod extends Pembayaran {
  const PembayaranCod() : super(MetodeBayar.cod);

  @override
  String get ringkasan => 'COD (bayar di tempat)';
}

class StokHabisException implements Exception {
  final String kode;
  final int diminta;
  final int tersedia;

  StokHabisException(this.kode, this.diminta, this.tersedia);

  @override
  String toString() =>
      'Stok $kode tidak cukup: minta $diminta, tersisa $tersedia';
}

class Produk {
  final String kode;
  final String nama;
  final int harga;
  final int stok;

  const Produk(this.kode, this.nama, this.harga, {this.stok = 0});

  @override
  String toString() => 'Produk($kode, $nama, ${harga.rupiah})';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Produk && other.kode == kode;

  @override
  int get hashCode => kode.hashCode;
}

class Keranjang {
  final Map<Produk, int> _items = {};

  Map<Produk, int> get items => Map.unmodifiable(_items);

  void tambah(Produk produk, int jumlah) {
    if (jumlah > produk.stok) {
      throw StokHabisException(produk.kode, jumlah, produk.stok);
    }
    _items.update(produk, (lama) => lama + jumlah, ifAbsent: () => jumlah);
  }

  Keranjang operator +(Keranjang lain) {
    final hasil = Keranjang();
    _items.forEach((p, j) => hasil._items[p] = j);
    lain._items.forEach(
      (p, j) => hasil._items.update(p, (lama) => lama + j, ifAbsent: () => j),
    );
    return hasil;
  }

  int get subtotal =>
      _items.entries.fold(0, (total, e) => total + e.key.harga * e.value);

  int get jumlahBarang => _items.values.fold(0, (a, b) => a + b);

  void cetak() {
    _items.forEach((produk, jumlah) {
      final baris = '${produk.nama} x$jumlah';
      print('  ${baris.padRight(20)} ${(produk.harga * jumlah).rupiah}');
    });
  }
}

void kirimNotif(String pesan) => print('[notif] $pesan');

String biayaAdminInfo(Pembayaran bayar) => switch (bayar.metode) {
      MetodeBayar.transfer => 'gratis biaya admin',
      MetodeBayar.ewallet => 'biaya admin ${bayar.biayaAdmin.rupiah}',
      MetodeBayar.cod => 'biaya admin ${bayar.biayaAdmin.rupiah} + verifikasi',
    };

void main() {
  print('=== TOKO DARING ===');

  final laptop = Produk('P01', 'Laptop', 9500000, stok: 3);
  final mouse = Produk('P02', 'Mouse', 150000, stok: 10);
  final kabel = Produk('P03', 'Kabel HDMI', 75000, stok: 5);

  final k1 = Keranjang()
    ..tambah(laptop, 1)
    ..tambah(mouse, 2);
  final k2 = Keranjang()..tambah(mouse, 1);

  final semua = k1 + k2;

  print('');
  print('--- KERANJANG (${semua.jumlahBarang} barang) ---');
  semua.cetak();
  print('Subtotal: ${semua.subtotal.rupiah}');

  const bayar = PembayaranEwallet('OVO');
  final total = semua.subtotal + bayar.biayaAdmin;

  print('');
  print('--- PEMBAYARAN ---');
  print('Metode  : ${bayar.metode.label}');
  print('Detail  : ${bayar.ringkasan}');
  print('Admin   : ${biayaAdminInfo(bayar)}');
  print('Total   : ${total.rupiah}');

  final Notifikasi notifikasi = kirimNotif;
  notifikasi('pesanan dikirim ke gudang');

  print('');
  print('--- UJI STOK ---');
  try {
    semua.tambah(kabel, 99);
  } on StokHabisException catch (e) {
    print('gagal: ${e.kode} diminta ${e.diminta}, tersedia ${e.tersedia}');
  } finally {
    print('transaksi selesai diproses');
  }

  final nota = <Produk, int>{laptop: 1, mouse: 3};
  print('');
  print('Nota berisi ${nota.length} jenis produk');
  final adaLaptop = nota.containsKey(Produk('P01', 'Laptop', 9500000));
  print('Laptop ada di nota? $adaLaptop');
}
