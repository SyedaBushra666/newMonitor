import 'package:flutter/material.dart';
import 'package:monitor/Providers/auth_provider.dart';
import 'package:monitor/Providers/home_providers/tracking_provider.dart';
import 'package:provider/provider.dart';

class TrackingCard extends StatelessWidget {
  const TrackingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final tracking = context.watch<TrackingProvider>();
 

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Live timer text from provider
            Text(
              tracking.elapsedText,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),
            const Text(
              "SoftSnip Project",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Start/Stop Button
            ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: tracking.status == TrackingStatus.running
                      ? Colors.red
                      : Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () async {
                  final userId = context.read<AuthProvider>().user?.id;

                  if (userId == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("User not logged in!")),
                    );
                    return;
                  }

                  if (tracking.status == TrackingStatus.running) {
                    // Stop auto capture first if slot exists
                    // if (tracking.currentSlotId != null) {
                    //   screenshotProvider
                    //       .toggleAutoCapture(tracking.currentSlotId!);
                    // }
                    // Then stop the session
                    tracking.stopSession();
                  } else {
                    // Start session
                    await tracking.startSession(userId);

                    // // Start auto capture for the current slot
                    // if (tracking.currentSlotId != null) {
                    //   screenshotProvider
                    //       .toggleAutoCapture(tracking.currentSlotId!);
                    // }
                  }
                },
                icon: Icon(
                  tracking.status == TrackingStatus.running
                      ? Icons.stop
                      : Icons.play_arrow,
                ),
                label: Text(
                  tracking.status == TrackingStatus.running
                      ? "Stop Timer"
                      : "Start Timer",
                )),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "No time limit",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    "Today: 00:00:00", // We'll hook this up later
                    style: TextStyle(color: Colors.grey),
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
