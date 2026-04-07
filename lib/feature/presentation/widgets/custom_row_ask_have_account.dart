
import 'package:flutter/material.dart';

class CustomRowAskHaveAccount extends StatelessWidget {
  final String labelOne;
  final String labelTwo;
  const CustomRowAskHaveAccount({super.key, required this.labelOne, required this.labelTwo});

  @override
  Widget build(BuildContext context) {
    return  Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    labelOne,
                    style: TextStyle(fontSize: 14)
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      labelTwo,
                      style: TextStyle(fontSize: 14 , color: Colors.orange)
                    ),
                  ),
                ],
              );
  }
}