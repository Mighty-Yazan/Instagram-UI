import 'package:flutter/material.dart';

class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {

  List names = ["Yazan", "Reem", "Samer", "Penelope", "Ahmed", "Marah", "Suliman", "Yaseen", "Nasser","Yazan", "Reem", "Samer", "Penelope", "Ahmed", "Marah", "Suliman", "Yaseen", "Nasser",];
  List<Color> colors = [Colors.red, Colors.yellow, Colors.blue, Colors.green];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data"), centerTitle: true),
      body: GridView.builder(
        scrollDirection: Axis.horizontal,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5),
        itemCount: names.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: colors[index % colors.length] ?? Colors.green,
                shape: BoxShape.circle
              ),
              child: Center(child: Text(names[index])),
            ),
          );
        },
      )
    );
  }
}
