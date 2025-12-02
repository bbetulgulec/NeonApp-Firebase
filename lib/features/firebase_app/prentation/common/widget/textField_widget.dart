import 'package:flutter/material.dart';

class TextfieldWidget extends StatefulWidget {
  final String? labelText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextEditingController? controller;

  const TextfieldWidget({
    super.key,
    this.labelText,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.isPassword = false,
    this.controller,
  });

  @override
  State<TextfieldWidget> createState() => _TextfieldWidgetState();
}

class _TextfieldWidgetState extends State<TextfieldWidget> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: widget.isPassword ? _obscureText : false,
      validator: widget.validator,
      decoration: InputDecoration(
        labelText: widget.labelText,
        border: const OutlineInputBorder(),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 2, 67, 121),
            width: 2,
          ),
        ),
        errorStyle: const TextStyle(color: Colors.red),

        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: Icon(
                  _obscureText ? Icons.visibility : Icons.visibility_off,
                ),
              )
            : null,
      ),
    );
  }
}
