import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Page controller for the carousel
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _postImages = [
    'https://images.squarespace-cdn.com/content/v1/57cf18ae6b8f5ba693497e1a/1679680162121-4FJ7PXBWN228KWKE44RQ/Watchf_AP_A_NY_USA_APHS461259_Twin_Towers_210834169685.jpg?format=2500w',
    'https://res.cloudinary.com/aenetworks/image/upload/c_fill,ar_2,w_3840,h_1920,g_auto/dpr_auto/f_auto/q_auto:eco/v1/world-trade-center-gettyimages-97280582?_a=BAVAZGID0',
    'https://i.ytimg.com/vi/dimMijTItDI/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLDrVekXq0HwKdRA9xRaGHVNNeBUaA',
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          backgroundColor: Color(0xfff8f8f8),
          centerTitle: true,
          title: Image.asset('assets/images/logo.png', scale: 15),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.5),
            child: Container(color: const Color(0xffa5a5a9), height: 0.5),
          ),
          leading: IconButton(
            onPressed: () {},
            icon: Icon(Icons.camera_alt_outlined),
            highlightColor: Colors.transparent,
            iconSize: 35,
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.live_tv_rounded),
              highlightColor: Colors.transparent,
              color: Color(0xff262626),
              iconSize: 30,
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.send),
              highlightColor: Colors.transparent,
              color: Color(0xff262626),
              iconSize: 30,
              padding: EdgeInsets.only(top: 2),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Stories Section
            Container(
              height: 110,
              padding: EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xffdbdbdb), width: 0.5),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Row(
                    spacing: 9,
                    children: [
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xfffdf24d),
                                        Color(0xfff93d80),
                                        Color(0xffb449b9),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.topRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/pfp.jpeg',
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text("Your Story"),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xff7600c1),
                                        Color(0xffd8034d),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtvjOOAjwn2EHz5VzgbYbCIRT7phazqKAh2w&s',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 19,
                                  child: Container(
                                    width: 30,
                                    height: 20,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xffc70182),
                                          Color(0xffdd063f),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      "LIVE",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text(
                              "George Floyd",
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xfffdf24d),
                                        Color(0xfff93d80),
                                        Color(0xffb449b9),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.topRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://instagram.famm6-1.fna.fbcdn.net/v/t51.2885-19/527348427_17946127668013207_58947257167430732_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby44MjguYzIifQ&_nc_ht=instagram.famm6-1.fna.fbcdn.net&_nc_cat=107&_nc_oc=Q6cZ2QE02GS8MvV4XasyGss-hz9B3cvWlAfkmwiP2pj0VO5xYfD95CpGqFL1mPZMfSv5Eo4&_nc_ohc=D3ED-HkvBnwQ7kNvwHyJD0F&_nc_gid=YOBO6enWp7Z_wAcCZNfaIQ&edm=AHzjunoBAAAA&ccb=7-5&oh=00_Afe_NrnqCzBe3VyJvLm1pHw5k5sNtNeA3v3w2ZjiV_1Dxw&oe=68EB5181&_nc_sid=ba8368',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text(
                              "El BOSS",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xff7600c1),
                                        Color(0xffd8034d),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://files.memebox.ir/thumbs/templates/3104a925-b122-498b-8a3f-e57bd2a2ba63.webp',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 19,
                                  child: Container(
                                    width: 30,
                                    height: 20,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xffc70182),
                                          Color(0xffdd063f),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      "LIVE",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text(
                              "Bashar Alassad",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xfffdf24d),
                                        Color(0xfff93d80),
                                        Color(0xffb449b9),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.topRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://www.vice.com/wp-content/uploads/sites/2/2021/06/1624466148170-screen-shot-2021-06-23-at-120145-pm.png?w=1024',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text(
                              "Gypsy Crusader",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xfffdf24d),
                                        Color(0xfff93d80),
                                        Color(0xffb449b9),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.topRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://cdn.al-ain.com/lg/images/2021/3/10/78-233531-maadi-kid-2.jpeg',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text(
                              "Mohammed Jaudat",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 70,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 75,
                                  height: 75,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xfffdf24d),
                                        Color(0xfff93d80),
                                        Color(0xffb449b9),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.topRight,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        'https://media-cldnry.s-nbcnews.com/image/upload/t_fit-1500w,f_auto,q_auto:best/rockcms/2024-10/241009-sean-diddy-combs-al-1415-3f180d.jpg',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 3),
                            Text("Diddy"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Posts Section
            Column(
              children: [
                // ======== ENTIRE POST CONTAINER ========
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      // ======== POST HEADER (Profile + Username + Location + More Icon) ========
                      Container(
                        padding: EdgeInsets.only(left: 12, top: 12, right: 12),
                        child: Row(
                          children: [
                            // --- Profile Picture ---
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://upload.wikimedia.org/wikipedia/commons/d/d4/George-W-Bush.jpeg',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            // --- Username + Below name ---
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Username + Verified Badge
                                Row(
                                  children: [
                                    Text(
                                      "George W. Bush ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Icon(
                                      Icons.verified,
                                      size: 15,
                                      color: Colors.blue,
                                    ),
                                  ],
                                ),
                                // Location text
                                Text(
                                  "New York City, USA",
                                  style: TextStyle(fontSize: 14.9),
                                ),
                              ],
                            ),
                            Spacer(),
                            // --- More (three dots) icon ---
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.more_horiz),
                            ),
                          ],
                        ),
                      ),

                      // ======== POST IMAGE CAROUSEL ========
                      Stack(
                        children: [
                          // Image Carousel
                          Container(
                            height: 275,
                            child: PageView(
                              controller: _pageController,
                              children: _postImages.map((url) {
                                return Container(
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage(url),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                          // Photo Counter (Top Right) - DYNAMIC
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${_currentPage + 1}/${_postImages.length}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // ======== POST ACTION BUTTONS (Like, Comment, Send, Save) ========
                      Container(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Row(
                              children: [
                                // Like button
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.favorite_border),
                                  iconSize: 30,
                                  color: Color(0xff262626),
                                  highlightColor: Colors.transparent,
                                ),
                                // Comment button
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.chat_bubble_outline),
                                  iconSize: 30,
                                  color: Color(0xff262626),
                                  highlightColor: Colors.transparent,
                                ),
                                // Send/Share button
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.send),
                                  iconSize: 30,
                                  color: Color(0xff262626),
                                  highlightColor: Colors.transparent,
                                ),
                                Spacer(),
                                // Save/Bookmark button
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.bookmark_border_outlined),
                                  iconSize: 30,
                                  color: Color(0xff262626),
                                  highlightColor: Colors.transparent,
                                ),
                              ],
                            ),

                            // Dots Indicator (centered)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(_postImages.length, (index) {
                                return Container(
                                  width: 6,
                                  height: 6,
                                  margin: EdgeInsets.symmetric(horizontal: 2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _currentPage == index
                                        ? Colors.blue
                                        : Colors.grey.withOpacity(0.5),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),


                      // ======== LIKES SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            // Small profile image of a liker
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://i.abcnewsfe.com/a/29ad17e0-4dec-488a-9c27-bdc2424ba5a5/electric-plane-ht-ml-240110_1704902584341_hpMain_16x9.jpg?w=992',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            // Text: Liked by X and others
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(text: 'Liked by '),
                                    TextSpan(
                                      text: 'Destruction_Airlines ',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(text: 'and '),
                                    TextSpan(
                                      text: '2,001,911 others',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ======== CAPTION SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.black, fontSize: 14),
                            children: [
                              TextSpan(
                                text: 'George W. Bush ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text:
                                "Behold one of the greatest architectural achievements on our planet. God bless you and God bless America. 🗣️🔥🦅🇺🇸",
                              ),
                              TextSpan(
                                text: "\nWait a minute... where is this plane going?",
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ======== COMMENTS LINK ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 8),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "View all 666 comments",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),

                      // ======== TIMESTAMP ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 12),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "24 years ago",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              children: [
                // ======== ENTIRE POST CONTAINER ========
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      // ======== POST HEADER (Profile + Username + Location + More Icon) ========
                      Container(
                        padding: EdgeInsets.only(left: 12, top: 12, right: 12),
                        child: Row(
                          children: [
                            // --- Profile Picture ---
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/images/pfp.jpeg',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            // --- Username + Below name ---
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Username + Verified Badge
                                Row(
                                  children: [
                                    Text(
                                      "Yazan Alastal ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Spacer(),
                            // --- More (three dots) icon ---
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.more_horiz),
                            ),
                          ],
                        ),
                      ),

                      // ======== POST IMAGE ========
                      Container(
                        height: 232,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                              'https://giffiles.alphacoders.com/991/99199.gif',
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      // ======== POST ACTION BUTTONS (Like, Comment, Send, Save) ========
                      Container(
                        child: Row(
                          children: [
                            // Like button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.favorite_border),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            // Comment button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.chat_bubble_outline),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            // Send/Share button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.send),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            Spacer(),
                            // Save/Bookmark button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.bookmark_border_outlined),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                          ],
                        ),
                      ),

                      // ======== LIKES SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            // Small profile image of a liker
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://instagram.famm10-1.fna.fbcdn.net/v/t51.2885-19/490201635_1382106116311460_6672392986217481229_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=instagram.famm10-1.fna.fbcdn.net&_nc_cat=108&_nc_oc=Q6cZ2QH3oH8S-Kr6RIZjnPsaMJKDYGXBdFjWm7q6FXuW8y5v4JjkhlOuwXfoDI5sIbOUmUo&_nc_ohc=sBiJbVzwTCYQ7kNvwHURgKE&_nc_gid=nPAoUuP0_WIhuDjZCwA13A&edm=ALGbJPMBAAAA&ccb=7-5&oh=00_AfezhaU9d8RySjD_BoRPEhAS6Px4kHHJkNEu95DqlJ_RyA&oe=68EBBA53&_nc_sid=7d3ac5',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            // Text: Liked by X and others
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(text: 'Liked by '),
                                    TextSpan(
                                      text: 'ayham_atiyat ',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(text: 'and '),
                                    TextSpan(
                                      text: '500 others',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ======== CAPTION SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.black, fontSize: 14),
                            children: [
                              TextSpan(
                                text: 'Yazan Alastal ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text:
                                "Uno de los mejores coches Lamborghini 🐎",
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ======== COMMENTS LINK ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 8),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "View all 50 comments",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),

                      // ======== TIMESTAMP ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 12),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "1 month ago",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              children: [
                // ======== ENTIRE POST CONTAINER ========
                Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      // ======== POST HEADER (Profile + Username + Location + More Icon) ========
                      Container(
                        padding: EdgeInsets.only(left: 12, top: 12, right: 12),
                        child: Row(
                          children: [
                            // --- Profile Picture ---
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://i.ytimg.com/vi/wYZux3BMc5k/hq720.jpg?sqp=-oaymwE7CK4FEIIDSFryq4qpAy0IARUAAAAAGAElAADIQj0AgKJD8AEB-AH-CYAC0AWKAgwIABABGHIgTihCMA8=&rs=AOn4CLDTVPsZSvjxjW_1OH901lJqff61Sw',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            // --- Username + Below name ---
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Username + Verified Badge
                                Row(
                                  children: [
                                    Text(
                                      "IShowSpeed ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                                // Location text
                                Text(
                                  "Lisbon, Portugal",
                                  style: TextStyle(fontSize: 14.9),
                                ),
                              ],
                            ),
                            Spacer(),
                            // --- More (three dots) icon ---
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.more_horiz),
                            ),
                          ],
                        ),
                      ),

                      // ======== POST IMAGE ========
                      Container(
                        height: 510,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                              'https://instagram.famm10-1.fna.fbcdn.net/v/t51.29350-15/354440300_801073371653051_8777419427461885928_n.jpg?stp=dst-jpg_e35_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6IkNBUk9VU0VMX0lURU0uaW1hZ2VfdXJsZ2VuLjE0NDB4MTgwMC5zZHIuZjI5MzUwLmRlZmF1bHRfaW1hZ2UuYzIifQ&_nc_ht=instagram.famm10-1.fna.fbcdn.net&_nc_cat=111&_nc_oc=Q6cZ2QGka2KLnOctBd4bDd7bqogQjKKtSFjhC-6bmy_IbVHPBN9kKsEOafqc1jp5q8qU2RQ&_nc_ohc=6IwvyYjtBPYQ7kNvwHflHLz&_nc_gid=q4t_kvVCG4cZczZNECi1QA&edm=APoiHPcBAAAA&ccb=7-5&ig_cache_key=MzEyNzQyNzU0OTc2MDg2NzY5NA%3D%3D.3-ccb7-5&oh=00_AfcgTvQuscnscSMUUDdjxfhapSJCT8EaK2qiRWKXzyzq2A&oe=68EBA3F1&_nc_sid=22de04',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // ======== POST ACTION BUTTONS (Like, Comment, Send, Save) ========
                      Container(
                        child: Row(
                          children: [
                            // Like button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.favorite_border),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            // Comment button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.chat_bubble_outline),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            // Send/Share button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.send),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                            Spacer(),
                            // Save/Bookmark button
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.bookmark_border_outlined),
                              iconSize: 30,
                              color: Color(0xff262626),
                              highlightColor: Colors.transparent,
                            ),
                          ],
                        ),
                      ),

                      // ======== LIKES SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: [
                            // Small profile image of a liker
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkgZ2sKXE4eOZS5Ek-0gy3EEtQEBCo3HujyQ&s',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            // Text: Liked by X and others
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(text: 'Liked by '),
                                    TextSpan(
                                      text: 'MrBeast ',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    TextSpan(text: 'and '),
                                    TextSpan(
                                      text: '15,978,153 others',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ======== CAPTION SECTION ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.black, fontSize: 14),
                            children: [
                              TextSpan(
                                text: 'IShowSpeed ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text:
                                "SIUUUUUUUUUUUUUUUUUUUUUUUUU",
                              ),
                            ],
                          ),
                        ),
                      ),

                      // ======== COMMENTS LINK ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 8),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "View all 186K comments",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),

                      // ======== TIMESTAMP ========
                      Container(
                        padding: EdgeInsets.only(left: 12, right: 12, bottom: 12),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "2 years ago",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
