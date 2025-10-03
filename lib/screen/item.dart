import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการเมนูอาหาร'),
        centerTitle: true,
        backgroundColor: Colors.cyanAccent, // โทนเดียวกับหน้าเพิ่มข้อมูล
      ),
      body: Column(
        children: [
          // รายการเมนู
          Expanded(
            child: ListView.builder(
              itemCount: emp.length,
              itemBuilder: (context, index) {
                final food = emp[index];

                final List<Color> colors = [
                  Colors.lightBlue.shade100,
                  Colors.green.shade100,
                  Colors.pink.shade100,
                  Colors.orange.shade100,
                  Colors.amber.shade100,
                ];
                final bg = colors[index % colors.length];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  elevation: 4,
                  color: bg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // รูปเมนู
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            food.foodpic.image,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) =>
                                const Icon(Icons.fastfood, size: 48, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // รายละเอียด
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text('ประเภทอาหาร : ${food.type.label}'),
                              Text('ส่วนประกอบ : ${food.component}'),
                              const SizedBox(height: 6),
                              Text(
                                'ราคา : ${food.price} บาท',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ปุ่ม Add (ตามการบ้าน: SizedBox+IconButton หลัง Expanded)
          SizedBox(
            width: 100,
            height: 80,
            child: IconButton(
              icon: const Icon(Icons.add, size: 40, color: Colors.amber),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddForm()),
                );
                setState(() {}); // รีเฟรชเมื่อกลับมาจากหน้าเพิ่มข้อมูล
              },
            ),
          ),
        ],
      ),
    );
  }
}
