import 'package:flutter/material.dart';
import 'package:monitor/home/components/header.dart';
import 'package:monitor/home/components/projects.dart';
import 'package:monitor/home/components/tracking_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              // TOP ROW WITH NOTES & NOTIFICATIONS
              const Header(),
              // TIMER CARD
             const  TrackingCard(),

              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: ProjectSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
