import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';

class AuthField extends StatefulWidget {
  final String? hintText;
  final TextEditingController controller;
  final Widget prefixIcon;
  final String labelText;
  final Widget? suffixIcon;
  final bool isObscureText;
  final bool isEmailField;
  const AuthField({super.key, required this.prefixIcon, this.suffixIcon, required this.labelText, this.hintText, required this.controller, this.isObscureText = false, this.isEmailField = false});

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isObscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        hintText: widget.hintText,
        labelText: widget.labelText,
        suffixIcon: widget.isObscureText
            ? IconButton(
                icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : widget.suffixIcon,
        border: const OutlineInputBorder(),
      ),
      validator: (value) => widget.isEmailField
          ? EasyRValidator.validateEmail(value)
          : widget.isObscureText
              ? EasyRValidator.validatePassword(value)
              : EasyRValidator.validateUsername(value),
      obscureText: _obscure,
      obscuringCharacter: '*',
      controller: widget.controller,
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