import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/item.dart';
import 'models/favorites_model.dart';
import 'widgets/item_list_section.dart';
import 'favorites_page.dart';

// เปลี่ยนมาเป็น StatefulWidget เพื่อจัดการข้อมูลคำค้นหา (Ephemeral State)
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. สร้างตัวแปรเก็บคำค้นหา
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // 2. กรองข้อมูลสินค้าตามคำค้นหาก่อนนำไปแสดงผล
    final filteredCatalog = catalog.where((item) {
      return item.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Marketplace'),
        actions: [
          IconButton(
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite),
                // .watch ทำให้ตัวเลขนี้อัปเดตเองทุกครั้งที่ FavoritesModel เปลี่ยน
                Text(' ${context.watch<FavoritesModel>().itemCount}'),
              ],
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 3. ช่องค้นหาสินค้า (Search Box)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหาสินค้า...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onChanged: (value) {
                // 4. สั่ง setState เพื่ออัปเดตตัวแปรและ Rebuild เฉพาะเมื่อมีการพิมพ์ค้นหา
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // 5. นำรายการสินค้าที่กรองแล้ว (filteredCatalog) ไปแสดงผลแทน catalog ตัวเต็ม
          Expanded(
            child: SingleChildScrollView(
              child: ItemListSection(catalog: filteredCatalog),
            ),
          ),
        ],
      ),
    );
  }
}
