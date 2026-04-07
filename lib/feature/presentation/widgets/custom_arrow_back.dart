

import 'package:flutter/material.dart';

class CustomArrowBack extends StatelessWidget {
  
  const CustomArrowBack({super.key, });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> Navigator.pop(context),
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.arrow_back_ios_rounded, color: Colors.black,)
      ),
    );
  }
}