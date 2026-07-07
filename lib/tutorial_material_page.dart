import 'package:flutter/material.dart'; //UI Location

class TutorialMaterialPage extends StatefulWidget {
  const TutorialMaterialPage({super.key});
  @override
  State<TutorialMaterialPage> createState() => _TutorialMaterialPageState();
}

class _TutorialMaterialPageState extends State<TutorialMaterialPage> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: const BorderSide(
          color: Colors.black,
          width: 3,
          strokeAlign: BorderSide.strokeAlignOutside),
      borderRadius: BorderRadius.circular(10),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        title: Text(
          'App Bar',
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    result.toString(),
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        fontStyle: FontStyle.italic),
                  ),
                  TextField(
                    controller: textEditingController,
                    decoration: InputDecoration(
                      focusedBorder: border,
                      enabledBorder: border,
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(
                        Icons.question_mark,
                        color: Colors.black,
                      ),
                      hintText: 'How many Subjects',
                      hintStyle: const TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        result = double.parse(textEditingController.text) * 81;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      shape: (RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                      backgroundColor: (Colors.black),
                      foregroundColor: (Colors.white),
                      minimumSize: Size(double.infinity, 40),
                      textStyle: (TextStyle(color: Colors.white)),
                    ),
                    child: Text(
                      'data',
                      style: TextStyle(fontSize: 16),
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
