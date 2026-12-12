import 'package:flutter/material.dart';

class CongViec {
  CongViec(this.tieuDe, {this.hoanThanh = false});

  final String tieuDe;
  bool hoanThanh;
}

class Trang2 extends StatefulWidget {
  const Trang2({super.key});

  @override
  State<Trang2> createState() => _TrangTodoState();
}

class _TrangTodoState extends State<Trang2> {
  final List<CongViec> _dsCongViec = [
    CongViec('Học Dart cơ bản'),
    CongViec('Học Flutter Widget'),
  ];
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _themCongViec() {
    final noiDung = _controller.text.trim();
    if (noiDung.isEmpty) return;

    setState(() {
      _dsCongViec.add(CongViec(noiDung));
      _controller.clear();
    });
  }

  void _toggleHoanThanh(int index, bool? value) {
    setState(() {
      _dsCongViec[index].hoanThanh = value ?? false;
    });
  }

  void _xoaCongViec(int index) {
    setState(() => _dsCongViec.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách công việc')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _themCongViec(),
                    decoration: const InputDecoration(
                      hintText: 'Nhập công việc mới...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _themCongViec,
                  child: const Text('Thêm'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _dsCongViec.isEmpty
                ? const Center(child: Text('Chưa có công việc nào.'))
                : ListView.builder(
                    itemCount: _dsCongViec.length,
                    itemBuilder: (context, index) {
                      final congViec = _dsCongViec[index];
                      return ListTile(
                        leading: Checkbox(
                          value: congViec.hoanThanh,
                          onChanged: (value) =>
                              _toggleHoanThanh(index, value),
                        ),
                        title: Text(
                          congViec.tieuDe,
                          style: TextStyle(
                            decoration: congViec.hoanThanh
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        trailing: IconButton(
                          tooltip: 'Xóa công việc',
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _xoaCongViec(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
