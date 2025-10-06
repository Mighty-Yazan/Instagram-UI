import 'package:flutter/material.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF9A87DC),
        centerTitle: true,
        title: const Text(

          "Testing App",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 25,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        leading: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.deepPurple, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 8,
                offset: Offset(3, 3),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDoBevHswss6GzK-0ZPMPq0j-97qoMRwqpSw&s',
              //fit: BoxFit.cover,
              width: 40,
              height: 40,
            ),
          ),
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2), // خلفية شفافة للايقونات
            ),
            child: IconButton(
              onPressed: () {
                // handle notifications tap
              },
              icon: Icon(Icons.notifications, color: Colors.white),
              tooltip: "Notifications",
            ),
          ),
          SizedBox(width: 5),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: IconButton(
              onPressed: () {
                // handle settings tap
              },
              icon: Icon(Icons.settings, color: Colors.white),
              tooltip: "Settings",
            ),
          ),
          SizedBox(width: 8), // مسافة من الحافة
        ],
      ),

      body: Align(
        child: Column(
          children: [

            // First widget
            Container(
              padding: EdgeInsets.all(15),
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.teal[100],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.teal, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff6eddd9),
                    offset: Offset(5, 5),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Text(
                "This is my first widget!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  //COLORS
                  color: Colors.red,
                  //background: Paint()..color = Colors.black12, // طريقة اخرى

                  //DECORATION
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.yellow,
                  decorationStyle: TextDecorationStyle.wavy,
                  decorationThickness: 1.5,

                  //FONT
                  fontSize: 25,
                  fontFamily: 'Caveat',
                  fontWeight: FontWeight.w900,
                  //fontStyle: FontStyle.italic
                  fontFeatures: [
                    //FontFeature('smcp'), // الحروف الصغيرة تظهر كحروف كبيرة بحجم أصغر
                    //FontFeature('c2sc'), //الحروف الكبيرة تتحول إلى Small Caps
                    //FontFeature('liga'), //دمج الحروف المتصلة مثل "fi" و "fl"
                    //FontFeature.oldstyleFigures(), // أرقام قديمة
                    //FontFeature.fractions() // تحويل الأرقام مثل 1/2 و 3/4 إلى كسور
                  ],

                  //MISC
                  letterSpacing: 0,
                  height: 2,
                  wordSpacing: 4,
                  shadows: [
                    Shadow(
                      color: Colors.blueAccent,
                      offset: Offset(2, 2),
                      blurRadius: 20,
                    ),
                  ],
                ),
              ),
            ),

            // Second widget
            Container(
              padding: EdgeInsets.all(15),
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.pink[100],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.pink, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    offset: Offset(5, 5),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red[300],
                      border: Border.all(color: Colors.pink, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Hello World!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[300],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      border: Border.all(color: Colors.pink, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "This is my second widget.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[900],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Third widget
            Container(
              padding: EdgeInsets.all(15),
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.green, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    offset: Offset(5, 5),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Text(
                "Third is my third widget.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 30,
                    backgroundColor: Colors.white70,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                    fontFamily: 'Caveat'
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
