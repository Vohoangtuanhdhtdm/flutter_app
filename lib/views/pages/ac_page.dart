import 'package:flutter/material.dart';

class AcPage extends StatelessWidget {
  const AcPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Image.network(
        "https://i.pinimg.com/736x/57/1f/b2/571fb25afaaaacabc3e8272dad641ec1.jpg",
      ),
    );
  }
}
