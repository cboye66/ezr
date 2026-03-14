import 'package:easyriz/utils/validators/validation.dart';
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
  final bool isEmailField;
  const AuthField({super.key, required this.prefixIcon, this.suffixIcon, required this.labelText, this.hintText, required this.controller, this.isObscureText = false, this.isEmailField = false});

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
      // validator: (value) {
      //   if(value!.isEmpty) {
      //     return "$hintText is invalid";
      //   }
      //   return null;
      // },
      validator: (value) => isEmailField ? EasyRValidator.validateEmail(value) : isObscureText ? EasyRValidator.validatePassword(value) : EasyRValidator.validateUsername(value),
      obscureText: isObscureText,
      obscuringCharacter: "*",
      controller: controller,
    );
  }
}

class CheckboxField extends FormField<bool> {
  CheckboxField(
      {super.key, Widget? title,
      super.onSaved,
      super.validator,
      bool super.initialValue = false,
      bool autovalidate = false})
      : super(
        builder: (FormFieldState<bool> state) {
          return CheckboxListTile(
            dense: state.hasError,
            title: title,
            value: state.value,
            contentPadding: const EdgeInsets.all(0.0),
            onChanged: state.didChange,
            subtitle: state.hasError
                ? Builder(
                    builder: (BuildContext context) => Text(
                      state.errorText ?? "",
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error),
                    ),
                  )
                : null,
            controlAffinity: ListTileControlAffinity.leading,
          );
        }
      );
}