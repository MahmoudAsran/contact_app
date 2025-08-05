import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE2F4F6)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          fontSize: 16,
          color: Color(0xFFFFF1D4),
          fontWeight: FontWeight.w400,
        ),
        decoration: InputDecoration(
          fillColor: const Color(0xFF29384D),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFFE2F4F6),
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          border: InputBorder.none,
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Color(0xFFEE403D),
              width: 2,
            ),
          ),
        ),
        cursorColor: const Color(0xFFFFF1D4),
      ),
    );
  }
}