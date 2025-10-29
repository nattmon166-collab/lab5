import 'package:flutter/material.dart';
import 'package:mobilelab2cet166/addform.dart';
import 'package:mobilelab2cet166/mogels/foodmenu.dart';

class Item extends StatefulWidget {
  const Item({super.key});
 
  @override
  State<Item> createState() => _ItemState();
}
 
class _ItemState extends State<Item> {
 
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: emp.length,
            itemBuilder: (context,index){
              final menu = emp[index];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color:menu.background,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 2,vertical: 3),
                padding: const EdgeInsets.all(30),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(emp[index].name,
                      style: const TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                      Text("ประเภทอาหาร : ${emp[index].type}",
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),),
                      Text("วัถุดิบ : ${emp[index].component}",
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),),
                      Text("ราคา : ${emp[index].price} บาท",
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),),
                    ],
                  ),
                  Image.asset(
                    emp[index].foodpic.image,
                    width: 70,
                    height: 70,
                  )
                ],
                ),
              );
            }
          ),
        ),
        SizedBox(
          width: 100,
          height: 80,
          child: IconButton(
            icon: const Icon(
              Icons.add,
              size: 40,
              color: Color.fromARGB(255, 114, 86, 2),
            ),
            onPressed: (){
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => const AddForm()));
            }
          )
        )
      ],
    );
  }
}