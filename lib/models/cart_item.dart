class CartItem {
  final String gambar;
  final String judul;
  final String deskripsi;
  final double harga;
  int jumlah;

  CartItem({
    required this.gambar,
    required this.judul,
    required this.deskripsi,
    required this.harga,
    this.jumlah = 0,
  });
}
