import 'package:flutter/material.dart';

Widget buildOvalTextField({
  required TextEditingController controller,
  required String labelText,
  required IconData iconData,
  bool obscureText = false,
  VoidCallback? toggleVisibility,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 6.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: Colors.grey.shade700, width: 1.4),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade200,
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: TextField(
      controller: controller,
      style: const TextStyle(color: Colors.black, fontSize: 14),
      obscureText: obscureText,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        labelText: labelText,
        labelStyle: const TextStyle(color: Colors.black, fontSize: 14),
        prefixIcon: Icon(iconData, color: Colors.black87, size: 18),
        suffixIcon: toggleVisibility == null
            ? null
            : IconButton(
          icon: Icon(
            obscureText ? Icons.visibility : Icons.visibility_off,
            color: Colors.black54,
            size: 18,
          ),
          onPressed: toggleVisibility,
        ),
        border: InputBorder.none,
      ),
    ),
  );
}


Widget underDevelopment(BuildContext context, String heading, String message, IconData icon){
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 80, color: Colors.purple),
        const SizedBox(height: 24),
        Text(
          heading,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back,color: Colors.white,),
          label: const Text("Back"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        )
      ],
    ),
  );
}