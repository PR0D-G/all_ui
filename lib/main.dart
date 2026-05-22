import 'package:all_ui/containermodel.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Ui());
}

class Ui extends StatelessWidget {
  const Ui({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.menu), onPressed: () {}),
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text(
          'ALL UI',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            Containermodel(
              height: 120,
              color: Colors.cyan,
              width: size.width,
              text: Text('container 1'),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Containermodel(
                  height: 120,
                  color: Colors.red,
                  width: size.width * 0.42,
                  text: const Text('container 2'),
                ),
                Spacer(),
                Containermodel(
                  color: Colors.red,
                  width: size.width * 0.42,
                  height: 120,
                  text: Text('container 3'),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 160,
              child: Stack(
                children: [
                  Containermodel(
                    color: Colors.lightGreen,
                    width: size.width * 0.7,
                    height: 120,
                    text: Text('Stack 1'),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 20,
                    child: Containermodel(
                      color: Colors.lightGreenAccent,
                      width: size.width * 0.28,
                      height: 60,
                      text: Text('Stack 2'),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              'Just Text',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
            SizedBox(height: 20),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Rich text is',
                    style: TextStyle(
                      color: Colors.amberAccent,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: ' Cool',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
