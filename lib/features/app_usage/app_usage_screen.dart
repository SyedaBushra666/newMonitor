// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:monitor/Providers/window_usage_provider.dart';
// import 'package:provider/provider.dart';


// class AppUsageScreen extends StatelessWidget {
//   const AppUsageScreen({super.key});

//   String formatDateTime(DateTime dt) => DateFormat('hh:mm:ss a').format(dt);
//   String formatDuration(Duration d) {
//     final minutes = d.inMinutes.remainder(60);
//     final seconds = d.inSeconds.remainder(60);
//     return '${d.inHours > 0 ? '${d.inHours}h ' : ''}${minutes}m ${seconds}s';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = context.watch<WindowUsageProvider>();
//     final usageRecords = provider.usageRecords;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("🧭 Application Usage History"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.delete_outline),
//             tooltip: "Clear All Records",
//             onPressed: () {}
//           )
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: usageRecords.isEmpty
//             ? const Center(child: Text("No usage records yet. Start a session to begin tracking."))
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Tracked Applications",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 16),
//                   Expanded(
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: DataTable(
//                         headingRowColor: WidgetStateProperty.all(Colors.grey[200]),
//                         columns: const [
//                           DataColumn(label: Text('App Name')),
//                           DataColumn(label: Text('Start Time')),
//                           DataColumn(label: Text('End Time')),
//                           DataColumn(label: Text('Duration')),
//                         ],
//                         rows: usageRecords.map((record) {
//                           return DataRow(cells: [
//                             DataCell(Text(record.appName)),
//                             DataCell(Text(formatDateTime(record.startTime))),
//                             DataCell(Text(formatDateTime(record.endTime))),
//                             DataCell(Text(formatDuration(record.duration))),
//                           ]);
//                         }).toList(),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }
