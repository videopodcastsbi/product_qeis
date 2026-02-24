import 'package:smk_product_app/models/metode.dart';

final List<MetodeBayar> dummyMetode = [
  MetodeBayar(
    id: 'm1',
    nama: 'Transfer Bank BCA',
    deskripsi: 'Transfer ke rekenening BCA 1234567890',
    imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5c/Bank_Central_Asia.svg/2560px-Bank_Central_Asia.svg.png',
  ),
  MetodeBayar(
    id: 'm2',
    nama: 'Transfer Bank Mandiri',
    deskripsi: 'Transfer ke rekenening Mandiri 0987654321',
    imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Bank_Mandiri_logo_2016.svg/2560px-Bank_Mandiri_logo_2016.svg.png',
  ),
  MetodeBayar(
    id: 'm3',
    nama: 'QRIS',
    deskripsi: 'Scan QR Code untuk pembayaran',
    imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a2/Logo_QRIS.svg/1200px-Logo_QRIS.svg.png',
  ),
  MetodeBayar(
    id: 'm4',
    nama: 'COD',
    deskripsi: 'Bayar ditempat saat barang sampai',
    imageUrl: 'https://cdn-icons-png.flaticon.com/512/1554/1554401.png',
  ),
];
