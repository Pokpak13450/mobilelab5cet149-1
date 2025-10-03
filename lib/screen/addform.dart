import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import '../main.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  // State ตัวแปรเก็บข้อมูล
  String _name = '';
  String _component = '';
  int _price = 0;

  FoodType _foodType = FoodType.values.first;
  Foodpic _foodpic = Foodpic.values.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูล"),
        centerTitle: true,
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ชื่ออาหาร
              TextFormField(
                maxLength: 20,
                decoration: const InputDecoration(
                  label: Text("ชื่ออาหาร", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "กรุณาป้อนชื่ออาหาร" : null,
                onSaved: (value) => _name = value!,
              ),

              const SizedBox(height: 20),

              // ส่วนประกอบสำคัญ
              TextFormField(
                maxLength: 100,
                decoration: const InputDecoration(
                  label:
                      Text("ส่วนประกอบสำคัญ", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) => (value == null || value.isEmpty)
                    ? "กรุณาป้อนส่วนประกอบสำคัญ"
                    : null,
                onSaved: (value) => _component = value!,
              ),

              const SizedBox(height: 20),

              // ราคา
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  label: Text("ราคา", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "กรุณาป้อนราคา";
                  if (int.tryParse(value) == null) return "กรุณาป้อนตัวเลขเท่านั้น";
                  return null;
                },
                onSaved: (value) => _price = int.tryParse(value ?? '0') ?? 0,
              ),

              const SizedBox(height: 20),

              // Dropdown เลือกชนิดอาหาร
              DropdownButtonFormField<FoodType>(
                value: _foodType,
                decoration: const InputDecoration(
                  label: Text("ชนิดอาหาร", style: TextStyle(fontSize: 20)),
                ),
                items: FoodType.values.map((key) {
                  return DropdownMenuItem(
                    value: key,
                    child: Text(key.label),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _foodType = value!),
                onSaved: (value) => _foodType = value!,
              ),

              const SizedBox(height: 20),

              // Dropdown เลือกรูปภาพ (รูป + ชื่ออาหาร)
              DropdownButtonFormField<Foodpic>(
                value: _foodpic,
                decoration: const InputDecoration(
                  label: Text("เลือกรูปภาพ", style: TextStyle(fontSize: 20)),
                ),
                items: Foodpic.values.map((pic) {
                  return DropdownMenuItem(
                    value: pic,
                    child: Row(
                      children: [
                        Image.asset(
                          pic.image,
                          width: 35,
                          height: 35,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported,
                                  size: 30, color: Colors.grey),
                        ),
                        const SizedBox(width: 10),
                        Text(pic.namefood, style: const TextStyle(fontSize: 18)),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _foodpic = value!),
                onSaved: (value) => _foodpic = value!,
              ),

              const SizedBox(height: 30),

              // ปุ่มบันทึก
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    emp.add(FoodMenu(
                      name: _name,
                      component: _component,
                      price: _price,
                      type: _foodType,
                      foodpic: _foodpic,
                    ));

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                              Text("บันทึกสำเร็จ! ขณะนี้มี ${emp.length} รายการ")),
                    );

                    _formKey.currentState!.reset();
                    setState(() {
                      _foodType = FoodType.values.first;
                      _foodpic = Foodpic.values.first;
                    });

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MyApp()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text("บันทึก",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
