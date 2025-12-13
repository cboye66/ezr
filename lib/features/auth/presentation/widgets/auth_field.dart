import 'package:flutter/material.dart';

// class AuthField extends StatelessWidget {
//   final String hintText;
//   final TextEditingController controller;
//   final bool isObscureText;
//   const AuthField({super.key, required this.hintText, required this.controller, this.isObscureText = false});

//   @override
//   Widget build(BuildContext context) {
//     return Center( child: SizedBox( 
//       width: 300,
//       child: TextFormField(
//       decoration: InputDecoration(
//         hintText: hintText
//       ),
//       validator: (value) {
//         if(value!.isEmpty) {
//           return "$hintText is missing";
//         }
//         return null;
//       },
//       obscureText: isObscureText,
//       obscuringCharacter: "*",
//       controller: controller,
//     )));
//   }
// }

class AuthField extends StatelessWidget {
  final String? hintText;
  final TextEditingController controller;
  final Widget prefixIcon;
  final String labelText;
  final Widget? suffixIcon;
  final bool isObscureText;
  const AuthField({super.key, required this.prefixIcon, this.suffixIcon, required this.labelText, this.hintText, required this.controller, this.isObscureText = false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        hintText: hintText,
        labelText: labelText,
        suffixIcon: suffixIcon,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if(value!.isEmpty) {
          return "$hintText is missing";
        }
        return null;
      },
      obscureText: isObscureText,
      obscuringCharacter: "*",
      controller: controller,
    );
  }
}
