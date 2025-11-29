import 'package:flutter/material.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
  TextEditingController heightcontroller = TextEditingController();
  TextEditingController weigthcontroller = TextEditingController();
  String result = "";
  void calculateBmi() {
    double height = double.parse(heightcontroller.text) / 100;
    double weigth = double.parse(weigthcontroller.text);
    double bmi = weigth / (height * height);
    setState(() {
      result = "your bmi is ${bmi.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(217, 244, 240, 243),
              const Color.fromARGB(255, 65, 66, 66),
              Colors.brown,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Text(
              "Bmi Calculator",
              style: TextStyle(
                color: const Color.fromARGB(255, 42, 42, 42),
                fontSize: 40,
              ),
            ),
            SizedBox(height: 50),
            SizedBox(
              height: 300,
              width: 300,
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: heightcontroller,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.height),
                          hintText: "Heigth(CM)",
                          fillColor: Colors.red,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      SizedBox(height: 35),
                      TextField(
                        controller: weigthcontroller,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.monitor_weight),
                          hintText: "Weigth KG",
                          fillColor: Colors.redAccent,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      SizedBox(height: 30),

                      GestureDetector(
                        onTap: calculateBmi,
                        child: Container(
                          height: 55,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black, Colors.white38],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "calculate",
                              style: TextStyle(
                                color: const Color.fromARGB(31, 28, 149, 50),
                              ),
                            ),
                          ),
                        ),
                      ),

                      Text(result,style: TextStyle(color: const Color.fromARGB(255, 251, 16, 16),fontSize: 25),),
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
