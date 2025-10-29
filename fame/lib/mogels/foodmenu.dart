import 'package:flutter/material.dart';
 
enum Foodpic {
  menu1(image: "assets/images/1.png"),
  menu2(image: "assets/images/1.png"),
  menu3(image: "assets/images/3.png"),
  menu4(image: "assets/images/4.png"),
  menu5(image: "assets/images/5.png"),
  menu6(image: "assets/images/6.png"),
  menu7(image: "assets/images/7.png");
 
  const Foodpic({required this.image});

  final String namefood;
  
  final dynamic image;
}

enum FoodType {
  ttype1(ty: "สเต็ก", background: Color.fromARGB(255, 200, 104, 69)),
  ttype2(ty: "Fast food", background: Color.fromARGB(255, 248, 158, 125)),
  ttype3(ty: "ก๋วยเตี๋ยว", background: Color.fromARGB(255, 80, 35, 19)),
  ttype4(ty: "อาหารทอด", background: Color.fromARGB(255, 224, 110, 69));

  const FoodType({required this.ty, required this.background});
  final String ty;
  final Color background;
}

class FoodMenu {
  FoodMenu(
      {required this.name,
      required this.type,
      required this.component,
      required this.price,
      required this.foodpic,
      required this.background,
      });
  String name;
  String type;
  String component;
  int price;
  Foodpic foodpic;
  Color background;
}
 
List<FoodMenu> emp = [
    FoodMenu(
        name: "สุกี้ผักรวม",
        type: "ต้ม",
        component: "ไข่ไก่,เกี๊ยวกุ้ง,ปุอัด,เบค่อน,ผักสด",
        price: 299,
        foodpic: Foodpic.menu1,
        background: const Color.fromARGB(255, 255, 179, 186)),
 
    FoodMenu(
        name: "ผักสลัด",
        type: "สุขภาพ",
        component: "แครอท,มะเขือเทศ,ผักรวม",
        price: 159,
        foodpic: Foodpic.menu2,
        background: const Color.fromARGB(255, 174, 255, 172)),
        
    FoodMenu(
        name: "เบอร์เกอร์",
        type: "สุขภาพ",
        component: "แครอท,มะเขือเทศ,ผักรวม",
        price: 159,
        foodpic: Foodpic.menu2,
        background: const Color.fromARGB(255, 174, 255, 172)),
  ];