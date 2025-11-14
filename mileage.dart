import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: MileageApp()));

class MileageApp extends StatefulWidget {
  @override
  _MileageAppState createState() => _MileageAppState();
}

class _MileageAppState extends State<MileageApp> {
  final distanceCtrl = TextEditingController();
  final fuelCtrl = TextEditingController();
  String result = "";

  void calculate() {
    final distance = double.tryParse(distanceCtrl.text);
    final fuel = double.tryParse(fuelCtrl.text);

    if (distance == null || fuel == null || distance <= 0 || fuel <= 0) {
      setState(() => result = "Enter valid numbers");
      return;
    }

    double mileage = distance / fuel;
    setState(() => result = "Mileage: ${mileage.toStringAsFixed(2)} km/l");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mileage Calculator")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: distanceCtrl,
              decoration: InputDecoration(labelText: "Distance Travelled (km)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              controller: fuelCtrl,
              decoration: InputDecoration(labelText: "Fuel Used (litres)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 15),
            ElevatedButton(onPressed: calculate, child: Text("Calculate")),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
