import 'package:flutter/material.dart';

class CustomTextForm extends StatefulWidget {
  final String label;
  final String hint;
  final IconData preicon;
  final TextEditingController controll;
  final FormFieldValidator vaild;
  final bool obscureText;
  final TextInputType keyboardType;

  const CustomTextForm({
    super.key,
    required this.label,
    required this.hint,
    required this.preicon,
    required this.controll,
    required this.vaild,
    this.obscureText = false,
    this.keyboardType = TextInputType.name,
  });

  @override
  State<CustomTextForm> createState() => _CustomTextFormState();
}

class _CustomTextFormState extends State<CustomTextForm> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controll,
      keyboardType: widget.keyboardType,
      obscureText: _isObscure,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: const TextStyle(color: Colors.black, fontSize: 15),
        hintText: widget.hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
        fillColor: Colors.white,
        filled: true,
        prefixIcon: Icon(widget.preicon, color: Colors.grey),
        suffixIcon: widget.obscureText
            ? IconButton(
          icon: Icon(
            _isObscure ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isObscure = !_isObscure;
            });
          },
        ) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
      validator: widget.vaild,
    );
  }
}
