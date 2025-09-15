import 'package:flutter/material.dart';
import 'package:monitor/Providers/window_usage_provider.dart';
import 'package:monitor/features/functions/active_window_code.dart';
import 'package:monitor/Providers/dashboard_provider.dart';
import 'package:monitor/Providers/screenshot_provider.dart';
import 'package:provider/provider.dart';

class ControlPanel extends StatelessWidget {
  const ControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardProvider>();
    final windowUsage = Provider.of<WindowUsageProvider>(context);

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Active Time: ${dashboard.formattedActiveTime}',
              style: const TextStyle(fontSize: 16)),
          Row(
            children: [
              _StatusBadge(running: dashboard.sessionRunning),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  final dashboard = context.read<DashboardProvider>();
                  final screenshot = context.read<ScreenshotProvider>();

                  // if (dashboard.sessionRunning) {
                  //   dashboard.toggleSession(); // Stop timer
                  //   screenshot.toggleAutoCapture("2"); // Stop screenshots
                  //   windowUsage.stopTracking(); // 🛑 Stop tracking window usage
                   
                  // } else {
                  //   dashboard.toggleSession(); // Start timer
                  //   screenshot.toggleAutoCapture("2"); // Start screenshots
                  //    windowUsage.startTracking();
                  // }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      dashboard.sessionRunning ? Colors.red : Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                    dashboard.sessionRunning ? 'Stop Session' : 'Start Session',
                    style: const TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool running;
  const _StatusBadge({required this.running});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: running ? Colors.green[600] : Colors.red[600],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        running ? 'Running' : 'Stopped',
        style:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
