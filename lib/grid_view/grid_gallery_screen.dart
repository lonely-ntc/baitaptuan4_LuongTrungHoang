import 'package:flutter/material.dart';

class GridGalleryScreen extends StatelessWidget {
  // Danh sách 12 Icons
  final List<IconData> icons = const [
    Icons.star, Icons.ac_unit, Icons.cake, Icons.cloud,
    Icons.directions_bike, Icons.eco, Icons.flash_on, Icons.gesture,
    Icons.hourglass_empty, Icons.music_note, Icons.palette, Icons.rowing
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('2. Grid View Gallery (Bonus)')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Section 1: GridView.count() - Fixed Column Grid
            _buildTitle('Fixed Column Grid'), // Title [cite: 11]
            _buildFixedColumnGrid(),

            SizedBox(height: 30),

            // Section 2: GridView.extent() - Responsive Grid
            _buildTitle('Responsive Grid'), // Title [cite: 17]
            _buildResponsiveGrid(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0, top: 10.0),
      child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  // Phần 1: GridView.count()
  Widget _buildFixedColumnGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 3, // Columns: 3 [cite: 7]
      crossAxisSpacing: 8, // Column spacing: 8 [cite: 9]
      mainAxisSpacing: 8, // Row spacing: 8 [cite: 8]
      childAspectRatio: 1, // Aspect ratio: 1 [cite: 10]
      children: List.generate(icons.length, (index) {
        return _buildGridItem(icons[index], 'Item ${index + 1}');
      }),
    );
  }

  // Phần 2: GridView.extent()
  Widget _buildResponsiveGrid() {
    return GridView.extent(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      maxCrossAxisExtent: 150, // Max cross-axis extent: 150 [cite: 13]
      crossAxisSpacing: 10, // Column spacing: 10 [cite: 15]
      mainAxisSpacing: 10, // Row spacing: 10 [cite: 14]
      childAspectRatio: 0.8, // Aspect ratio: 0.8 [cite: 16]
      children: List.generate(icons.length, (index) {
        return _buildGridItem(icons[index], 'Item ${index + 1}');
      }),
    );
  }

  // Yêu cầu cho mỗi mục lưới
  Widget _buildGridItem(IconData icon, String label) {
    return Container(
      // Container có màu sắc với góc bo tròn [cite: 19]
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(15.0),
        border: Border.all(color: Colors.teal, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon hoặc image centered in each grid item [cite: 20]
          Icon(icon, size: 40, color: Colors.teal.shade700),
          SizedBox(height: 8),
          // Label text below each item (e.g., "Item 1") [cite: 21]
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }
}