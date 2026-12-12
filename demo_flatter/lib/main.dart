import 'package:flutter/material.dart';

import 'TrangHoSo.dart';
import 'ListSanphamSP.dart';
import 'Trang2.dart';
import 'Trang4.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trang chủ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TrangChu(),
    );
  }
}

class TrangChu extends StatefulWidget {
  const TrangChu({super.key});

  @override
  State<TrangChu> createState() => _TrangChuState();
}

class _TrangChuState extends State<TrangChu> {
  // Lưu mục menu đang được chọn
  int selectedIndex = 0;

  // Danh sách các màn hình hiển thị trong body
  final List<Widget> pages = [
    ListSanphamSP(),
    TrangHoSo(),
    Trang2(),
    Trang4(),
  ];

  // Danh sách tên menu
  final List<String> menuItems = ['Home', 'Sản phẩm', 'Trang2', 'Trang 4'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chu',
        style: TextStyle(fontSize: 30, fontFamily: 'Northwell'),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Thanh menu
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text(
                'MENU',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            // Tạo các mục menu
            ...List.generate(menuItems.length, (index) {
              return ListTile(
                leading: Icon(
                  index == 0
                      ? Icons.home
                      : index == 0
                      ? Icons.shopping_bag_outlined
                      : Icons.looks_two,
                ),
                title: Text(menuItems[index]),
                selected: selectedIndex == index,
                selectedTileColor: Colors.indigo.shade100,

                // Xử lý sự kiện click
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });

                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),

      // Nội dung thay đổi theo menu được chọn
      body: pages[selectedIndex],

      bottomNavigationBar: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(3, (index) {
              final pageIndex = index + 1;
              final isSelected = selectedIndex == pageIndex;
              final color = isSelected ? Colors.indigo : const Color.fromARGB(255, 196, 56, 56);
              final labels = ['Sản phẩm', 'Trang 2', 'Trang 4'];
              final icons = [
                Icons.shopping_bag_outlined,
                Icons.looks_two,
                Icons.looks_3,
              ];

              return Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      selectedIndex = pageIndex;
                    });
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icons[index], color: color),
                      const SizedBox(height: 4),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: color,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
