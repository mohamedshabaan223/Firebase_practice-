
import 'package:flutter/material.dart';
class CustomOrDivider extends StatelessWidget {
  const CustomOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(child: Divider(color: Color(0XFFE8ECF4),)),
        SizedBox(width: 45),
        Text(
          'Or',
          style:TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.grey)
        ),
        SizedBox(width: 45),
        Expanded(child: Divider(color: Color(0XFFE8ECF4))),
      ],
    );
  }
}
