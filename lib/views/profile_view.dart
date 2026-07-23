import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header Profile
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.grey.shade200)),
                  child: const Icon(Icons.settings, color: Color(0xFF1B2A1F)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'),
                    ),
                    Positioned(
                      bottom: 0, right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF638C6F)),
                        child: const Icon(Icons.energy_savings_leaf, size: 14, color: Colors.white),
                      ),
                    )
                  ],
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Aflahul Ahnaf', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B2A1F))),
                    Text('@aflahulahnaf', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 12, color: Colors.grey),
                        Text(' Bekasi, INA', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        SizedBox(width: 10),
                        Icon(Icons.calendar_month, size: 12, color: Colors.grey),
                        Text(' Joined March 2023', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Passionate about sustainability and giving things a second life. Every item shared is a step toward less waste.',
              style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.3),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _tagChip('Top Donor', const Color(0xFFD9EAD3)),
                _tagChip('Community Pillar', const Color(0xFFFCE4D6)),
                _tagChip('Green Hero', const Color(0xFFEFEFEF)),
              ],
            ),
            const SizedBox(height: 20),

            // Card Dashboard (Donation, Received, Waste Saved)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dashboardCard('24', 'Items Donated', Icons.home_work_outlined, const Color(0xFFE2F0D9)),
                _dashboardCard('7', 'Received', Icons.favorite_border, const Color(0xFFFCE4D6)),
                _dashboardCard('48 kg', 'Waste Saved', Icons.eco, const Color(0xFFE2F0D9)),
              ],
            ),
            const SizedBox(height: 20),

            // Banner Dampak Lingkungan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF8BAE97), borderRadius: BorderRadius.circular(30)),
              child: const Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.white30, child: Icon(Icons.eco, color: Colors.white)),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Environmental Impact', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('~48 kg of waste diverted', style: TextStyle(color: Colors.white, fontSize: 11)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Listings Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Listings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B2A1F))),
                TextButton(onPressed: (){}, child: const Text('View all', style: TextStyle(color: Color(0xFFB06F53))))
              ],
            ),
            
            // Dummy List Item Saya
            _myListingItem('Vintage Wooden Chair', 'Furniture • 2 days ago', 'Available', const Color(0xFFE2F0D9), const Color(0xFF385723)),
            const SizedBox(height: 10),
            _myListingItem('Ceramic Table Lamp', 'Home Decor • 5 days ago', 'Requested', const Color(0xFFFCE4D6), const Color(0xFFC65911)),
            const SizedBox(height: 10),

            const Divider(),
            
            // List Menu Navigasi Bawah Profile
            ListTile(
              leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle), child: const Icon(Icons.notifications_outlined, size: 18)),
              title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              subtitle: const Text('Manage your alerts', style: TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {},
            ),
            ListTile(
              leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle), child: const Icon(Icons.security, size: 18)),
              title: const Text('Privacy & Safety', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              subtitle: const Text('Control your data', style: TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {},
            ),
            ListTile(
              leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle), child: const Icon(Icons.help_outline, size: 18)),
              title: const Text('Help & Support', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagChip(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }

  Widget _dashboardCard(String value, String label, IconData icon, Color color) {
    return Container(
      width: 105,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200)
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _myListingItem(String title, String subtitle, String status, Color bgStatus, Color textStatus) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.shade100)),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
            child: const Center(child: Icon(Icons.chair, size: 24, color: Colors.grey)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: bgStatus, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: textStatus)),
                const SizedBox(width: 6),
                Text(status, style: TextStyle(color: textStatus, fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }
}