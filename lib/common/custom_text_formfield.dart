import 'package:flutter/material.dart';

class CustomTextFormfield extends StatefulWidget {
  final IconData icon;
  final String hintText;
  final String labelText;
  final bool isPassword;
  final TextEditingController controller;

  // This allows each screen to provide its own validation logic.
  final String? Function(String?)? validator;

  const CustomTextFormfield({
    super.key,
    required this.icon,
    required this.hintText,
    required this.labelText,
    this.isPassword = false,
    required this.controller,
    this.validator,
  });

  @override
  State<CustomTextFormfield> createState() => _CustomTextFormfieldState();
}

class _CustomTextFormfieldState extends State<CustomTextFormfield> {
  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          widget.labelText,

          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF3D3D3D),
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: widget.controller,

          obscureText: widget.isPassword ? _isObscured : false,

          // Pass the validator received from LoginScreen into Flutter's TextFormField.
          validator: widget.validator,

          decoration: InputDecoration(
            hintText: widget.hintText,

            filled: true,

            fillColor: const Color(0xFFF5F5F5),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              borderSide: const BorderSide(
                color: Color(0xFFFF5A1F),

                width: 1.5,
              ),
            ),

            prefixIcon: Icon(widget.icon),

            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _isObscured
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),

                    onPressed: () {
                      setState(() {
                        _isObscured = !_isObscured;
                      });
                    },
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
