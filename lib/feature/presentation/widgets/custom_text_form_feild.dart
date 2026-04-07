
import 'package:firebase/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';


class CustomTextFormFiled extends StatefulWidget {
  final String hintText;
   final bool isPassword;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;


  const CustomTextFormFiled({super.key, required this.hintText, this.keyboardType, this.controller,  this.isPassword = false, this.onChanged, this.validator});

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
 bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: widget.onChanged,
      obscureText: widget.isPassword&&isObscure,
      cursorColor: Colors.orange,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      controller: widget.controller,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(

        filled: true,
        fillColor: Colors.grey,
        hintText: widget.hintText,
        suffixIcon: widget.isPassword ? Padding(
          padding: EdgeInsets.all(10.0),
          child: InkWell(
            onTap: () {
              isObscure =!isObscure;
              setState(() {
                
              });
            },
            child: isObscure ? Icon(Icons.visibility_off) : SvgPicture.asset(Assets.icons.eye)),
        ) : null,
        hintStyle:TextStyle(fontSize: 15, color: Colors.grey),
        border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder:  OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.orangeAccent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey),
        ),

      ),
    );
  }
}