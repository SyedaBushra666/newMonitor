import 'package:flutter/material.dart';




class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;

        return Column(
          children: [
            const SizedBox(height: 20),

            // Performance chart
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(24),
                child: const Center(
                  child: Text(
                    'Performance Chart Placeholder',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 18),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Screenshots section
          //   Expanded(
          //     child: Consumer<ScreenshotProvider>(
          //       builder: (context, value, child) {
          //         if (value.imageList.isEmpty) {
          //           return const Center(
          //             child: Text(
          //               "Press the play button to start monitoring",
          //               style: TextStyle(fontSize: 16, color: Colors.white70),
          //             ),
          //           );
          //         }

          //         return isWide
          //             ? GridView.builder(
          //                 padding: const EdgeInsets.all(16),
          //                 gridDelegate:
          //                     const SliverGridDelegateWithFixedCrossAxisCount(
          //                   crossAxisCount: 4,
          //                   crossAxisSpacing: 16,
          //                   mainAxisSpacing: 16,
          //                   childAspectRatio: 4 / 3,
          //                 ),
          //                 itemCount: value.imageList.length,
          //                 itemBuilder: (context, index) {
          //                   return ScreenshotCard(
          //                     imageBytes: value.imageList[index],
          //                   );
          //                 },
          //               )
          //             : ListView.builder(
          //                 padding: const EdgeInsets.all(16),
          //                 itemCount: value.imageList.length,
          //                 itemBuilder: (context, index) {
          //                   return Padding(
          //                     padding: const EdgeInsets.only(bottom: 12),
          //                     child: ScreenshotCard(
          //                       imageBytes: value.imageList[index],
          //                     ),
          //                   );
          //                 },
          //               );
          //       },
          //     ),
          //   ),
           ],
        );
      },
    );
  }
}


// class DashboardContent extends StatelessWidget {
//   const DashboardContent({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
//         ],
//       ),
//       child: const Center(
//         child: Text(
//           'Performance Chart Placeholder',
//           style: TextStyle(color: Colors.blueGrey, fontSize: 18),
//         ),
//       ),
//     );
//   }
// }
