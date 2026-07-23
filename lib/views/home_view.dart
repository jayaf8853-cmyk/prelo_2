import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/item_model.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  void _seedInitialData(Box<ItemModel> box) {
    if (box.isEmpty) {
      box.add(ItemModel(
        id: '1',
        name: 'Vintage Wooden Chair',
        category: 'Furniture',
        status: 'Available',
        condition: 'Good',
        location: 'Brooklyn, NY',
        dateAdded: '2 days ago',
        views: 34,
      ));
      box.add(ItemModel(
        id: '2',
        name: 'Ceramic Table Lamp',
        category: 'Home Decor',
        status: 'Requested',
        condition: 'Like New',
        location: 'Manhattan, NY',
        dateAdded: '5 days ago',
        views: 71,
      ));
    }
  }

  Color _getStatusColor(String status) {
    if (status == 'Available') return const Color(0xFFE2F0D9);
    if (status == 'Requested') return const Color(0xFFFCE4D6);
    return const Color(0xFFEDEDED);
  }

  Color _getTextStatusColor(String status) {
    if (status == 'Available') return const Color(0xFF385723);
    if (status == 'Requested') return const Color(0xFFC65911);
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    final Box<ItemModel> itemBox = Hive.box<ItemModel>('items_box');
    _seedInitialData(itemBox);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('GOOD MORNING', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
                    Row(
                      children: [
                        const Text('Maya', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1B2A1F))),
                        const SizedBox(width: 8),
                        Image.asset('assets/wave.png', width: 28, height: 28, errorBuilder: (c, e, s) => const Text('👋', style: TextStyle(fontSize: 24))),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.grey.shade200)),
                      child: const Icon(Icons.notifications_none, color: Color(0xFF1B2A1F)),
                    ),
                    const SizedBox(width: 10),
                    const CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),

            // Search bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.grey.shade200)),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Search items to donate or request...',
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Banner Donasi
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFF638C6F), borderRadius: BorderRadius.circular(28)),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
                          child: const Text('COMMUNITY DRIVE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 10),
                        const Text('Donate items, change lives.', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        const Text('Your unused goods can make a real difference.', style: TextStyle(color: Colors.white70, fontSize: 11)),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF638C6F),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          onPressed: () {}, 
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [Text('Donate Now'), SizedBox(width: 5), Icon(Icons.arrow_forward, size: 16)],
                          ),
                        )
                      ],
                    ),
                  ),
                  // Ilustrasi Donasi Box
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(color: const Color(0xFF82A68D), borderRadius: BorderRadius.circular(20)),
                    child: const Center(child: Text('📦', style: TextStyle(fontSize: 40))),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Indikator Statistik Grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statCard('12.4k', 'Items Donated', Icons.eco, const Color(0xFF638C6F)),
                _statCard('3,210', 'Community', Icons.people, const Color(0xFFD39E82)),
                _statCard('8.2t', 'Waste Saved', Icons.recycling, const Color(0xFF638C6F)),
                _statCard('+340', 'This Month', Icons.show_chart, const Color(0xFFD36F55)),
              ],
            ),
            const SizedBox(height: 25),

            // Kategori
            const Text('Browse by Category', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B2A1F))),
            const SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoryChip('All', true),
                  _categoryChip('Furniture', false),
                  _categoryChip('Books', false),
                  _categoryChip('Clothing', false),
                  _categoryChip('Electronics', false),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // List Recents
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Listings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B2A1F))),
                TextButton(onPressed: (){}, child: const Text('See all', style: TextStyle(color: Color(0xFFD36F55))))
              ],
            ),
            
            ValueListenableBuilder(
              valueListenable: itemBox.listenable(),
              builder: (context, Box<ItemModel> box, _) {
                if(box.values.isEmpty) return const Center(child: Text('No data'));
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: box.values.length,
                  itemBuilder: (context, index) {
                    final item = box.values.elementAt(index);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
                      child: Row(
                        children: [
                          Container(
                            width: 60, height: 60,
                            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
                            child: const Center(child: Icon(Icons.image_outlined, color: Colors.grey)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                const SizedBox(height: 4),
                                Text('${item.category} • ${item.condition}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                const SizedBox(height: 4),
                                Text(item.location, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: _getStatusColor(item.status), borderRadius: BorderRadius.circular(12)),
                            child: Text(item.status, style: TextStyle(color: _getTextStatusColor(item.status), fontSize: 10, fontWeight: FontWeight.bold)),
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label, IconData icon, Color color) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 8, color: Colors.grey), textAlign: TextAlign.center, maxLines: 1),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFB06F53) : Colors.white, 
        borderRadius: BorderRadius.circular(20),
        border: isSelected ? null : Border.all(color: Colors.grey.shade200)
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 12, fontWeight: FontWeight.w500)),
      ),
    );
  }
}