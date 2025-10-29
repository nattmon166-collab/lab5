import 'package:flutter/material.dart';
import 'package:mobilelab2cet166/main.dart';
import 'package:mobilelab2cet166/mogels/foodmenu.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  // --- ตัวแปร State สำหรับเก็บค่าจากฟอร์ม ---
  String _name = '';
  String _component = '';
  int _price = 0;
  // แก้ไข: _foodType ต้องไม่ใช่ final เพื่อให้ Dropdown เปลี่ยนค่าได้
  FoodType _foodType = FoodType.ttype1; 
  Foodpic _foodpic = Foodpic.menu1;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("เพิ่มข้อมูล"),
          backgroundColor: const Color.fromARGB(255, 253, 241, 187),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            // แก้ไข: เพิ่ม SingleChildScrollView เพื่อแก้ปัญหาคีย์บอร์ดล้นจอ (ข้อ 21)
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  TextFormField(
                    maxLength: 20,
                    decoration: const InputDecoration(
                      label: Text(
                        "ชื่ออาหาร",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "กรุณาป้อนชื่ออาหาร";
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _name = value!;
                    },
                  ),
                  TextFormField(
                    maxLength: 100, // แก้ไข: ตามโจทย์ข้อ 4 คือ 100
                    decoration: const InputDecoration(
                      label: Text(
                        "ส่วนประกอบสำคัญ",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "กรุณาป้อนส่วนประกอบสำคัญ";
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _component = value!;
                    },
                  ),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      label: Text(
                        "ราคา",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    onSaved: (value) {
                      _price = int.parse(value ?? '0');
                    },
                  ),
                  const SizedBox(height: 20),

                  // เพิ่ม Dropdown สำหรับ "ชนิดอาหาร" ที่หายไป
                  DropdownButtonFormField<FoodType>(
                    value: _foodType,
                    decoration: const InputDecoration(
                      label: Text(
                        "ชนิดอาหาร",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    items: FoodType.values.map((type) {
                      return DropdownMenuItem<FoodType>(
                        value: type,
                        child: Text(type.ty),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _foodType = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // --- ส่วนของ Dropdown ที่แก้ไขแล้ว ---
                  DropdownButtonFormField<Foodpic>( // แก้ไข: ชนิดข้อมูลเป็น Foodpic
                    value: _foodpic,
                    decoration: const InputDecoration(
                      label: Text(
                        "เลือกรูปภาพ", // แก้ไข: ชื่อ Label
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    items: Foodpic.values.map((pic) { // แก้ไข: เปลี่ยน key เป็น pic
                      return DropdownMenuItem<Foodpic>( // แก้ไข: ชนิดข้อมูลเป็น Foodpic
                        value: pic,
                        // แก้ไข: แสดงทั้งรูปและชื่อ (ข้อ 20)
                        child: Row(
                          children: [
                            Text(pic.namefood),
                            const SizedBox(width: 10),
                            Image.asset(
                              pic.image,
                              width: 30,
                              height: 30,
                            )
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _foodpic = value!; // แก้ไข: ไม่ต้อง as Foodpic แล้ว
                      });
                    },
                  ),
                  // --- สิ้นสุดส่วนที่แก้ไข ---
                  
                  const SizedBox(height: 20),

                  FilledButton(
                    onPressed: () {
                      // แก้ไข: เพิ่มเงื่อนไข if เพื่อตรวจสอบว่าฟอร์มถูกต้องหรือไม่ก่อนบันทึก
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        emp.add(FoodMenu(
                            name: _name,
                            type: _foodType.ty,
                            component: _component,
                            price: _price,
                            foodpic: _foodpic,
                            background: _foodType.background));
                        _formKey.currentState!.reset();
                        // กลับไปหน้าหลักหลังบันทึก
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MyApp()));
                      }
                    },
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.amberAccent),
                    child: const Text(
                      "บันทึก",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}