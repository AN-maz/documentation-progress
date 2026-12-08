// Latihan 2 — Tipe data
//
// TODO:
// 1. Buat variabel int, double, String, bool lalu cetak semuanya.
// 2. Buat List<String> berisi 3 nama buah, cetak isi dan panjangnya.
// 3. Buat Set<String> berisi 3 nama buah (dengan 1 duplikat),
//    cetak isi dan panjangnya. Perhatikan bedanya dengan List.
// 4. Buat Map<String, dynamic> berisi 'nama' dan 'umur',
//    lalu cetak nilai dari kunci 'nama'.

void main() {
  // TODO: mulai di sini

  String nama = 'Purwa';
  int umur = 10;
  bool hidup = true;

  print('nama : $nama, umur: $umur, hidup: $hidup');

  List<String> buah = ['apple','rambutan','semangka'];
  print(buah);
  print(buah.length);

  Set<String> buah2 = {'durian','lemon','manggis','durian'};
  print(buah2);
  print(buah2.length);

  Map<String,dynamic> bio = {
    "nama" : "Purwa",
    "umur" : 12
  };

  print(bio["nama"]);
}
