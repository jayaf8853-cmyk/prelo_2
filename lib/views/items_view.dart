import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/item_model.dart';

class ItemsView extends StatefulWidget {
  const ItemsView({super.key});

  @override
  State<ItemsView> createState() => _ItemsViewState();
}

class _ItemsViewState extends State<ItemsView> {
  String _selectedFilter = 'All Items';

  Color _getStatusColor(String status) {
    if (status == 'Available') return const Color(0xFFE2F0D9);
    if (status == 'Requested') return const Color(0xFFFCE4D6);
    return const Color(0xFFEFEFEF);
  }

  Color _getTextStatusColor(String status) {
    if (status == 'Available') return const Color(0xFF385723);
    if (status == 'Requested') return const Color(0xFFC65911);
    return Colors.grey.shade700;
  }

  @override
  Widget build(BuildContext context) {
    final Box<ItemModel> itemBox = Hive.box<ItemModel>('items_box');

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('All Items', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1B2A1F))),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
                    child: const Icon(Icons.tune, size: 20),
                  )
                ],
              ),
              const SizedBox(height: 10),
              const Text('4 items in your area', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 15),

              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.grey.shade200)),
                child: const TextField(
                  decoration: InputDecoration(icon: Icon(Icons.search, color: Colors.grey), hintText: 'Search items...', border: InputBorder.none),
                ),
              ),
              const SizedBox(height: 15),

              // Sub Filter Chip
              Row(
                children: [
                  _filterChip('All Items'),
                  _filterChip('Available'),
                  _filterChip('Requested'),
                ],
              ),
              const SizedBox(height: 15),

              // Daftar Item Builder
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: itemBox.listenable(),
                  builder: (context, Box<ItemModel> box, _) {
                    final items = box.values.where((item) {
                      if (_selectedFilter == 'Available') return item.status == 'Available';
                      if (_selectedFilter == 'Requested') return item.status == 'Requested';
                      return true;
                    }).toList();

                    if(items.isEmpty) {
                      return const Center(child: Text('Tidak ada item pada filter ini'));
                    }

                    return ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
                          child: Row(
                            children: [
                              Container(
                                width: 70, height: 70,
                                decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(18)),
                                child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                    const SizedBox(height: 3),
                                    Text(item.category, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(color: const Color(0xFFEAF2EC), borderRadius: BorderRadius.circular(10)),
                                          child: Text(item.condition, style: const TextStyle(color: Color(0xFF50785C), fontSize: 10, fontWeight: FontWeight.w500)),
                                        ),
                                        const SizedBox(width: 8),
                                        Row(
                                          children: [
                                            const Icon(Icons.location_on, size: 10, color: Colors.grey),
                                            const SizedBox(width: 2),
                                            Text(item.location, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                          ],
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Text(item.dateAdded, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                        const Spacer(),
                                        const Icon(Icons.remove_red_eye_outlined, size: 12, color: Colors.grey),
                                        const SizedBox(width: 3),
                                        Text('${item.views}', style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(color: _getStatusColor(item.status), borderRadius: BorderRadius.circular(12)),
                                  child: Text(item.status, style: TextStyle(color: _getTextStatusColor(item.status), fontSize: 9, fontWeight: FontWeight.bold)),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String label) {
    bool isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFB06F53) : const Color(0xFFF1EDE6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 12, fontWeight: FontWeight.w500)),
      ),
    );
  }
}