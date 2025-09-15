import 'package:flutter/material.dart';
import 'package:monitor/Providers/dashboard_provider.dart';
import 'package:monitor/features/newdashboard/control_panel.dart';
import 'package:monitor/features/newdashboard/dashboard_content.dart';
import 'package:monitor/features/newdashboard/sidebar.dart';
import 'package:monitor/features/newdashboard/toolbar.dart';
import 'package:provider/provider.dart';


class Newdashboard extends StatefulWidget {
  const Newdashboard({super.key});

  @override
  State<Newdashboard> createState() => _NewdashboardState();
}

class _NewdashboardState extends State<Newdashboard> with SingleTickerProviderStateMixin {
  late DashboardProvider dashboardProvider;

  @override
  void initState() {
    super.initState();
    dashboardProvider = DashboardProvider(this);
  }

  @override
  void dispose() {
    dashboardProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: dashboardProvider,
      child: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          Sidebar(),
          Expanded(
            child: Column(
              children: [

                TopBar(),
                 ControlPanel(),
                Expanded(child: DashboardContent()),
               
              ],
            ),
          ),
        ],
      ),
    );
  }
}
