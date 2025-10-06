import 'package:flutter/material.dart';

class Images extends StatelessWidget {
  const Images({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Images", style: TextStyle(fontSize: 30)),
        centerTitle: true,
      ),
      body: Image.asset('assets/images/interstellar.jpg'),
    );
  }
}
