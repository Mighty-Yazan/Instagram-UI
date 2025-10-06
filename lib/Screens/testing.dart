import 'package:flutter/material.dart';
import 'package:youtube_explaination/Screens/catch_me_if_you_can.dart';
import 'package:youtube_explaination/Screens/interstellar.dart';

class TestingScreen extends StatefulWidget {
  const TestingScreen({super.key});

  @override
  State<TestingScreen> createState() => _TestingScreenState();
}

class _TestingScreenState extends State<TestingScreen> {
  List employee = [
    {"fname": "Yazan", "age": "21", "lname": "Alastal"},
    {"fname": "Reem", "age": "22", "lname": "Obaid"},
    {"fname": "Sara", "age": "17", "lname": "Dalal"},
    {"fname": "Rawa", "age": "20", "lname": "Alastal"},
    {"fname": "Ayham", "age": "23", "lname": "Atiyat"},
    {"fname": "Ali", "age": "18", "lname": "Alrefai"},
    {"fname": "Rami", "age": "29", "lname": "Albahbahani"},
    {"fname": "Saeed", "age": "15", "lname": "Alameen"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Films",
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.w900,
            fontSize: 35,
          ),
        ),
        centerTitle: true,
        leading: Transform.translate(
          offset: Offset(10, 0),
          child: Transform.scale(
            scale: 0.85,
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/mexicano.jpeg'),
            ),
          ),
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.menu, color: Colors.deepPurple, size: 35),
            ),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 15),
        elevation: 4,
        shadowColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.black,
        child: ListView(
          padding: EdgeInsets.fromLTRB(2,10,2,10),
          children: [
            Card(
              color: Color(0xFF1A1A1A), // Dark gray with purple undertone
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => InterstellarMovieScreen(),
                    ),
                  );
                },
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/interstellar.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Interstellar",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Sci-fi, Adventure, Intelligence\n\n2014",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "9.1",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF1F1A2E), // Dark purple-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CatchMeMovieScreen(),
                    ),
                  );
                },
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/catch_me_if_you_can.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Catch me if you can",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Thriller, Comedy, Crime fiction\n\n2002",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "10",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.deepPurple,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF2D1A2E), // Dark magenta-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {},
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/forrest_gump.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Forrest Gump",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Comedy, Romance, Drama\n\n1994",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "8",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF1A2E2D), // Dark teal-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {},
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/the_green_mile.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "The Green Mile",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Supernatural, Thriller, Drama\n\n1999",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "10",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF2D2A1A), // Dark olive-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {},
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/prisoners.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Prisoners",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Thriller, Detective fiction, Crime\n\n2013",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "8.8",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF1A1F2E), // Dark blue-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {},
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/zodiac.jpeg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Zodiac",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Intelligence, Thrilling, Crime\n\n2007",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "9.2",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xFF2E1A1A), // Dark burgundy-gray
              elevation: 4,
              shadowColor: Colors.deepPurple.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.deepPurple.withOpacity(0.3), width: 1),
              ),
              child: InkWell(
                onTap: () {},
                splashColor: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: 170,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          AspectRatio(
                            aspectRatio: 2/3,
                            child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(12),
                              ),
                              child: Image.asset(
                                "assets/images/se7en.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListTile(
                              title: Text(
                                "Se7en",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: Text(
                                "Horror, Crime, Thriller\n\n1995",
                                style: TextStyle(color: Colors.grey[300]),
                              ),
                              contentPadding: EdgeInsets.only(right: 3, left: 15),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(
                              Icons.star_rate_rounded,
                              color: Colors.amber,
                              size: 55,
                            ),
                            Transform.translate(
                              offset: Offset(0, 2.5),
                              child: Text(
                                "8.5",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                  color: Colors.black,
                                  height: 5.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}