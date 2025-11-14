import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: AttendanceApp()));

class AttendanceApp extends StatefulWidget {
  @override
  _AttendanceAppState createState() => _AttendanceAppState();
}

class _AttendanceAppState extends State<AttendanceApp> {
  final totalCtrl = TextEditingController();
  final attendedCtrl = TextEditingController();
  String result = "";

  void calculate() {
    final total = double.tryParse(totalCtrl.text);
    final attended = double.tryParse(attendedCtrl.text);

    if (total == null || attended == null || total <= 0 || attended < 0) {
      setState(() => result = "Enter valid numbers");
      return;
    }

    double percent = (attended / total) * 100;
    setState(() => result = "Your Attendance: ${percent.toStringAsFixed(2)}%");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Attendance Calculator")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: totalCtrl,
              decoration: InputDecoration(labelText: "Total Classes"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            TextField(
              controller: attendedCtrl,
              decoration: InputDecoration(labelText: "Attended Classes"),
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
