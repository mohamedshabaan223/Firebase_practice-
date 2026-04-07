
import 'package:flutter/material.dart';


class CustomeBotton extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final void Function()? onTap;
  const CustomeBotton({super.key, required this.label, this.backgroundColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ,
      child: Container(
        width: 331,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.orange,
          border: Border.all(
            color: backgroundColor == Colors.white
                ? Colors.black
                : Colors.orange,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 15,  color: backgroundColor == Colors.white
                ? Colors.black
                : Colors.white,)
        ),
      ),
    );
  }
}
