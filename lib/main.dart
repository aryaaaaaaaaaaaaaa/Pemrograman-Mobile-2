import 'package:flutter/material.dart';

void main() {
  runApp(const ViaDaratApp());
}

class ViaDaratApp extends StatelessWidget {
  const ViaDaratApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ViaDarat - Travel Elf & Bus',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Model Data Travel
class TravelModel {
  final String namaArmada;
  final String jenis; // 'Elf' atau 'Bus'
  final String rute;
  final String jam;
  final String harga;
  final double rating;
  final String fasilitas;

  TravelModel({
    required this.namaArmada,
    required this.jenis,
    required this.rute,
    required this.jam,
    required this.harga,
    required this.rating,
    required this.fasilitas,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // State untuk Pencarian dan Filter
  String searchQuery = '';
  String selectedFilter = 'Semua';

  // Data Dummy Armada Travel (Elf & Bus)
  final List<TravelModel> allTravel = [
    TravelModel(
      namaArmada: 'Baraya Travel (Isuzu Elf Long)',
      jenis: 'Elf',
      rute: 'Tangerang (Poris) → Subang',
      jam: '08:00 WIB',
      harga: 'Rp 95.000',
      rating: 4.8,
      fasilitas: 'AC, Reclining Seat, Bagasi',
    ),
    TravelModel(
      namaArmada: 'Bhineka Shuttle',
      jenis: 'Bus',
      rute: 'Jakarta (Lebak Bulus) → Subang',
      jam: '10:30 WIB',
      harga: 'Rp 110.000',
      rating: 4.7,
      fasilitas: 'AC, USB Port, Reclining Seat',
    ),
    TravelModel(
      namaArmada: 'Cipaganti Shuttle (Elf)',
      jenis: 'Elf',
      rute: 'Bandung → Kalijati, Subang',
      jam: '13:00 WIB',
      harga: 'Rp 85.000',
      rating: 4.6,
      fasilitas: 'AC, Musik, Kursi Nyaman',
    ),
    TravelModel(
      namaArmada: 'Primajasa Eksekutif',
      jenis: 'Bus',
      rute: 'Tangerang → Purwakarta',
      jam: '15:15 WIB',
      harga: 'Rp 120.000',
      rating: 4.9,
      fasilitas: 'AC, Toilet, Reclining Seat, USB',
    ),
    TravelModel(
      namaArmada: 'DayTrans Shuttle (Elf)',
      jenis: 'Elf',
      rute: 'Jakarta → Pagaden, Subang',
      jam: '17:00 WIB',
      harga: 'Rp 100.000',
      rating: 4.7,
      fasilitas: 'AC, Free Wi-Fi, Charger Port',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Logika Filter dan Pencarian Data Dummy
    List<TravelModel> filteredList = allTravel.where((travel) {
      final matchesSearch = travel.namaArmada.toLowerCase().contains(searchQuery.toLowerCase()) ||
                            travel.rute.toLowerCase().contains(searchQuery.toLowerCase());
      
      if (selectedFilter == 'Semua') {
        return matchesSearch;
      } else {
        return matchesSearch && travel.jenis == selectedFilter;
      }
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HEADER SECTION (Row, Container, Text) - Menggunakan Nama "ViaDarat"
            Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.redAccent[700],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'VIADARAT',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: const [
                          Icon(Icons.alt_route, color: Colors.white, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'Shuttle & Elf Ekspedisi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                        onPressed: () {},
                      ),
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: Colors.teal, size: 20),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // KONTEN UTAMA DENGAN SCROLL
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  // 2. SEARCH BAR (Komponen Interaktif 1)
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari armada elf, bus, atau rute...',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. BANNER PROMO (Menggunakan Stack & Container)
                  Stack(
                    children: [
                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [Colors.redAccent[700]!, Colors.redAccent[400]!],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                      // Ikon Airport Shuttle
    Positioned(
      right: -10,
      bottom: -10,
      child: Icon(
        Icons.airport_shuttle,
        size: 140,
        color: Colors.white.withOpacity(0.18),
      ),
    ),
    Positioned(
      right: 16,
      bottom: 12,
      child: Text(
        'VIADARAT by Arya Ramadhan',
        style: TextStyle(
          color: Colors.white.withOpacity(0.6),
          fontSize: 14,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'PROMO PERJALANAN',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Pesan Kursi Travel Lebih Praktis',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Nikmati perjalanan aman dan nyaman.',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 4. FILTER ARMADA (Komponen Interaktif 2)
                  const Text(
                    'Pilih Jenis Armada',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildFilterChip('Semua'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Elf'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Bus'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 5. DAFTAR ARMADA TRAVEL (ListView & Card)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Armada Tersedia',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '(${filteredList.length} ditemukan)',
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Jika data kosong
                  filteredList.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: Text(
                              'Armada travel tidak ditemukan.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final travel = filteredList[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              travel.jenis == 'Elf' ? Icons.airport_shuttle : Icons.directions_bus,
                                              color: Colors.redAccent[700],
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              travel.namaArmada,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(Icons.star, color: Colors.amber, size: 16),
                                            const SizedBox(width: 4),
                                            Text(
                                              travel.rating.toString(),
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 20),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            travel.rute,
                                            style: const TextStyle(fontSize: 13, color: Colors.black87),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.access_time, size: 16, color: Colors.grey),
                                        const SizedBox(width: 6),
                                        Text(
                                          travel.jam,
                                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.check_circle_outline, size: 16, color: Colors.green),
                                        const SizedBox(width: 6),
                                        Text(
                                          travel.fasilitas,
                                          style:  TextStyle(fontSize: 12, color: Colors.green[700]),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          travel.harga,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.redAccent[700],
                                          ),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Memilih ${travel.namaArmada}')),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.redAccent[700],
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                          ),
                                          child: const Text('Pilih Kursi'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Tombol Filter
  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: Colors.redAccent[700],
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontWeight: FontWeight.bold,
      ),
      backgroundColor: Colors.white,
      onSelected: (bool selected) {
        setState(() {
          selectedFilter = label;
        });
      },
    );
  }
}