import 'package:flutter/material.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Katalog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      home: const AnaSayfa(),
    );
  }
}


class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  final List<Map<String, String>> sepet = [];
  String aramaKelimesi = "";

  
  final List<Map<String, dynamic>> urunler = const [
    {
      'ad': 'Kablosuz Kulaklık Pro',
      'altBaslik': 'Premium Ses',
      'fiyat': '1299',
      'detay': 'Aktif gürültü engelleme özellikli, 24 saat pil ömrü sunan premium kablosuz kulaklık.',
      'resim': 'assets/kulaklik.jpg',
      'ozellikler': ['ANC', 'Bluetooth 5.3', '24 Saat Pil']
    },
    {
      'ad': 'Akıllı Saat Series 8',
      'altBaslik': 'Sağlık Takibi',
      'fiyat': '8500',
      'detay': 'Adım sayar, kalp ritmi ölçer ve su geçirmez tasarıma sahip yeni nesil akıllı saat.',
      'resim': 'assets/saat.jpg',
      'ozellikler': ['Su Gecirmez', 'AOD Ekran', 'GPS']
    },
    {
      'ad': 'Mekanik Klavye',
      'altBaslik': 'Oyuncu Ozel',
      'fiyat': '2100',
      'detay': 'RGB aydınlatmalı, Blue switch mekanik tuşlu tam boy oyuncu klavyesi.',
      'resim': 'assets/klavye.jpg',
      'ozellikler': ['RGB', 'Blue Switch', 'Mekanik']
    },
    {
      'ad': 'Ergonomik Mouse',
      'altBaslik': 'Yuksek Hassasiyet',
      'fiyat': '850',
      'detay': 'Uzun süreli kullanımlar için bilek destekli, 16.000 DPI hassasiyetli mouse.',
      'resim': 'assets/mouse.jpg',
      'ozellikler': ['16K DPI', 'Ergonomik', 'Kablosuz']
    },
    {
      'ad': '27 inc Oyuncu Monitoru',
      'altBaslik': '144Hz Akicilik',
      'fiyat': '5400',
      'detay': '1ms tepki süresi ve IPS paneli ile akıcı oyun deneyimi sunan monitör.',
      'resim': 'assets/monitor.jpg',
      'ozellikler': ['144Hz', '1ms Tepki', 'IPS Panel']
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtrelenmisUrunler = urunler.where((urun) {
      final String urunAdi = urun['ad']!.toString().toLowerCase();
      return urunAdi.contains(aramaKelimesi.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Discover', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined, color: Colors.black, size: 28),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SepetSayfasi(
                        sepetListesi: sepet, 
                        onTemizle: () {
                          setState(() {
                            sepet.clear();
                          });
                        }
                      ),
                    ),
                  );
                },
              ),
              if (sepet.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${sepet.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Find your perfect device.', style: TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 16),
            
            // ARAMA CUBUGU
            Container(
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
              child: TextField(
                onChanged: (deger) {
                  setState(() {
                    aramaKelimesi = deger;
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('GIFT STORE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                      Text('Find special tech gifts', style: TextStyle(color: Colors.white.withAlpha(230), fontSize: 12)),
                    ],
                  ),
                  const Icon(Icons.card_giftcard, color: Colors.white, size: 36),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // GRID LISTE
            Expanded(
              child: filtrelenmisUrunler.isEmpty
                  ? const Center(child: Text('Urun bulunamadi.'))
                  : GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: filtrelenmisUrunler.length,
                      itemBuilder: (context, index) {
                        final urun = filtrelenmisUrunler[index];
                        return GestureDetector(
                          onTap: () async {
                            final eklenenUrun = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UrunDetaySayfasi(
                                  ad: urun['ad']!,
                                  fiyat: urun['fiyat']!,
                                  detay: urun['detay']!,
                                  resim: urun['resim']!,
                                  ozellikler: List<String>.from(urun['ozellikler']),
                                ),
                              ),
                            );
                            if (eklenenUrun != null) {
                              setState(() {
                                sepet.add(eklenenUrun);
                              });
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Image.asset(
                                        urun['resim']!,
                                        fit: BoxFit.contain,
                                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 50),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(urun['ad']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                                      Text(urun['altBaslik']!, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                      const SizedBox(height: 4),
                                      Text('${urun['fiyat']} TL', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, fontSize: 14)),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}


class UrunDetaySayfasi extends StatelessWidget {
  final String ad;
  final String fiyat;
  final String detay;
  final String resim;
  final List<String> ozellikler;

  const UrunDetaySayfasi({super.key, required this.ad, required this.fiyat, required this.detay, required this.resim, required this.ozellikler});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black), onPressed: () => Navigator.pop(context)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      resim,
                      height: 250,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, size: 100),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(ad, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('$fiyat TL', style: const TextStyle(fontSize: 22, color: Colors.blueGrey, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(detay, style: const TextStyle(fontSize: 15, color: Colors.grey, height: 1.5)),
                  const SizedBox(height: 24),
                  const Text('Specifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ozellikler.map((ozellik) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                        child: Text(ozellik, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('✓ $ad sepetinize eklendi!'), backgroundColor: Colors.black, behavior: SnackBarBehavior.floating),
                  );
                  Navigator.pop(context, {'ad': ad, 'fiyat': fiyat, 'resim': resim});
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Add to Cart', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class SepetSayfasi extends StatelessWidget {
  final List<Map<String, String>> sepetListesi;
  final VoidCallback onTemizle;

  const SepetSayfasi({super.key, required this.sepetListesi, required this.onTemizle});

  int toplamHesapla() {
    int toplam = 0;
    for (var urun in sepetListesi) {
      toplam += int.parse(urun['fiyat']!);
    }
    return toplam;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: const Text('Cart', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (sepetListesi.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red), 
              onPressed: () { 
                onTemizle(); 
                Navigator.pop(context); 
              }
            )
        ],
      ),
      body: sepetListesi.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 70, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
                  Text('Add items to start shopping', style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: sepetListesi.length,
                    itemBuilder: (context, index) {
                      final urun = sepetListesi[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          children: [
                            Container(
                              width: 70, height: 70,
                              decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
                              padding: const EdgeInsets.all(8),
                              child: Image.asset(urun['resim']!, fit: BoxFit.contain),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(urun['ad']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  Text('${urun['fiyat']} TL', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('${toplamHesapla()} TL', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black, 
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                          ),
                          child: const Text('Checkout', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}