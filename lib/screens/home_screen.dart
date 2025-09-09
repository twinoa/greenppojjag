import 'package:flutter/material.dart';
import 'package:greenppojjag/colors.dart';
import 'package:greenppojjag/screens/add_plant.dart';
import 'package:greenppojjag/screens/notifications.dart';
import 'package:greenppojjag/screens/setting.dart';
import 'package:greenppojjag/widgets/carousel_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Notifications()),
            ),
          },
          icon: Icon(Icons.notifications),
          color: greenColor1,
        ),
        title: Text(
          "그린뽀짝",
          style: TextStyle(color: greenColor1, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              ),
            },
            icon: Icon(Icons.settings_rounded, color: greenColor1),
          ),
        ],
      ),
      body: CarouselWidget(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: greenColor1,
        onPressed: () => {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddPlant()),
          ),
        },
        shape: CircleBorder(),
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startDocked,
    );
  }
}
