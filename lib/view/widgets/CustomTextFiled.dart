
import 'package:flutter/material.dart';

class CustomTextFiled extends StatefulWidget {
  const CustomTextFiled({super.key});

  @override
  State<CustomTextFiled> createState() => _CustomTextFiledState();
}

class _CustomTextFiledState extends State<CustomTextFiled> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width*0.55,
      height: MediaQuery.sizeOf(context).height*0.08,
      child: Container(
       decoration: BoxDecoration(
         color: Colors.white,
         border: Border.all(
             color: Colors.yellowAccent.shade700,
           width: 2
         ),
         borderRadius: BorderRadius.circular(10)
       ),
        child: const TextField(
          decoration: InputDecoration(
            hintStyle: TextStyle(color: Colors.black,
            fontSize: 18,
            ),
            hintText: 'Search',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.clear,
              size: 30,
              color: Colors.black,
            ),
            suffixIcon: Icon(Icons.cancel,
              size: 30,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
