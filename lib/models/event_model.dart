class EventModel {
  String nama;
  String tanggal;
  String lokasi;
  String deskripsi;
  String kategori;

  EventModel({
    required this.nama,
    required this.tanggal,
    required this.lokasi,
    required this.deskripsi,
    this.kategori = 'Umum',
  });
}