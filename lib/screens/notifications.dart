import 'package:flutter/material.dart';
import 'package:greenppojjag/colors.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => {Navigator.pop(context)},
          icon: Icon(Icons.arrow_back_outlined),
          color: greenColor1,
        ),
        centerTitle: true,
        title: Text(
          "알림",
          style: TextStyle(color: greenColor1, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(child: Text("알림이 없습니다.")),
    );
  }
}
