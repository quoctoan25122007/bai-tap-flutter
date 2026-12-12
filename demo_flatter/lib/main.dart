import 'package:flutter/material.dart';

import 'ListSanphamSP.dart';
import 'Trang2.dart';
import 'Trang4.dart';
import 'TrangHoSo.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cửa hàng sản phẩm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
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
  int selectedIndex = 0;

  // Mỗi tên menu phải trỏ đúng màn hình cùng vị trí trong danh sách này.
  final List<Widget> pages = const [
    ListSanphamSP(),
    TrangHoSo(),
    Trang2(),
    Trang4(),
  ];

  final List<String> menuItems = const [
    'Sản phẩm',
    'Hồ sơ sinh viên',
    'Công việc',
    'Trang chủ',
  ];

  final List<IconData> menuIcons = const [
    Icons.shopping_bag_outlined,
    Icons.person_outline,
    Icons.check_circle_outline,
    Icons.home_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cửa hàng sản phẩm',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'MENU ỨNG DỤNG',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ...List.generate(menuItems.length, (index) {
              return ListTile(
                leading: Icon(menuIcons[index]),
                title: Text(menuItems[index]),
                selected: selectedIndex == index,
                selectedTileColor: Colors.indigo.shade100,
                onTap: () {
                  setState(() => selectedIndex = index);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(3, (index) {
              final pageIndex = index + 1;
              final isSelected = selectedIndex == pageIndex;
              final labels = ['Hồ sơ', 'Công việc', 'Trang chủ'];
              final icons = [
                Icons.person_outline,
                Icons.check_circle_outline,
                Icons.home_outlined,
              ];

              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => selectedIndex = pageIndex),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icons[index],
                        color: isSelected ? Colors.indigo : Colors.grey,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        labels[index],
                        style: TextStyle(
                          color: isSelected ? Colors.indigo : Colors.grey,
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
