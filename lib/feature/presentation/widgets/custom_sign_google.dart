
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';


class CustomSignGoogle extends StatelessWidget {
  const CustomSignGoogle({super.key, required this.imageUrl, required this.label, this.onTap});
  final String imageUrl;
  final String label ;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap ,
      child: Container(
        
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color:Color(0xffE8ECF4) ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(imageUrl),
            SizedBox(width:12 ,),
            Text(label, style: TextStyle(fontSize: 14),)
          ],
        ),
      ),
    );
  }
}