import 'package:flutter/material.dart';

Color getHeartColor(int stage) {
  List<Color> colors = [
    Colors.amber,
    Colors.pink,
    Colors.purple,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.yellow,
    Colors.cyan,
    Colors.teal,
    Colors.indigo,
    Colors.lime,
    Colors.brown,
    Colors.grey,
    Colors.deepOrange,
    Colors.deepPurple,
    Colors.lightBlue,
    Colors.lightGreen,
    Colors.pinkAccent,
    Colors.purpleAccent,
    Colors.blueAccent,
    Colors.redAccent,
    Colors.orangeAccent,
    Colors.greenAccent,
    Colors.tealAccent,
    Colors.cyanAccent,
    Colors.indigoAccent,
    Colors.limeAccent,
    Colors.amberAccent,
    Color(0xffFF6F61),
    Color(0xffFF1493),
    Color(0xff8A2BE2),
    Color(0xff00CED1),
    Color(0xffFFD700),
    Color(0xffFF69B4),
    Color(0xff7FFFD4),
    Color(0xff40E0D0),
    Color(0xffDC143C),
    Color(0xff9932CC),
    Color(0xff00FA9A),
    Color(0xffFF4500),
    Color(0xff1E90FF),
    Color(0xffBA55D3),
    Color(0xff32CD32),
    Color(0xffFF8C00),
    Color(0xff4B0082),
    Color(0xffFFB6C1),
    Color(0xff20B2AA),
    Color(0xffF08080),
    Color(0xffDA70D6),
    Color(0xff87CEEB),
    Color(0xff98FB98),
    Color(0xffDDA0DD),
    Color(0xffF4A460),
  ];

  return colors[(stage - 1) % colors.length];
}

class RoutePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('مسیر تمرین'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff87CEEB),
              Color(0xff40E0D0),
              Color(0xff98FB98),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            scrollbars: true,
            
          ),
          child: ListView.builder(
            physics: AlwaysScrollableScrollPhysics(),
            itemCount: 150000,
            itemBuilder: (context, index) {
              int stage = index + 1;

              return SizedBox(
                height: 110,
                child: Align(
                  alignment: index.isEven
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: SizedBox(
                      width: 70,
                      height: 70,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.favorite,
                            color: getHeartColor(stage),
                            size: 70,
                            shadows: [
                              Shadow(
                                color: getHeartColor(stage),
                                blurRadius: 15,
                              ),
                            ],
                          ),
                          Text(
                            '$stage',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ),
  );
}class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade100,
      appBar: AppBar(
        title: Text('تمرین سرپا'),
      ),
      body: Stack(
        children: [
          Center(
            child: Text(
              'آماده ای برا تمرین قشنگتتت؟؟؟؟؟؟',
              style: TextStyle(
                fontSize: 22,
              ),
            ),
          ),
          Positioned(
            bottom: 210,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RoutePage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(300, 60),
                  backgroundColor: Colors.red,
                ),
                child: Text(
                  'شروع تمرین',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}