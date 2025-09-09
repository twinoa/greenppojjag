import 'package:flutter/material.dart';
import 'package:greenppojjag/colors.dart';

class AddPlant extends StatelessWidget {
  const AddPlant({super.key});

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
          "검색",
          style: TextStyle(color: greenColor1, fontWeight: FontWeight.bold),
        ),
      ),
      body: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: SearchBar(
              shape: WidgetStateProperty.all(
                ContinuousRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
