import 'package:flutter/material.dart';


class DashboardView extends StatelessWidget {
   const DashboardView({super.key});
  

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 114, 123, 130),
      appBar: AppBar(
        title: const Center(
            child:  Text(
          "Welcome To Monitiorization",
          style: TextStyle(color: Colors.white),
        )),
        backgroundColor: const Color.fromARGB(255, 1, 26, 38),
      ),
      // body: const  DashboardBody(),

//        floatingActionButton: Consumer<ScreenshotProvider>(
//   builder: (context, provider, child) {
//     return FloatingActionButton(
//       backgroundColor: const Color.fromARGB(255, 1, 26, 38),
//       onPressed: () {
//       //  provider.toggleAutoCapture(); // Start or stop auto capture
//       },
//       child: Icon(
//         provider.isAutoCapturing ? Icons.stop : Icons.play_arrow,
//         size: 32,
//         color: Colors.white,
//       ),
//     );
//   },
// ),
      // floatingActionButton: FloatingActionButton(
      //    backgroundColor: const Color.fromARGB(255, 1, 26, 38),
      //     onPressed: () async{
      //       screenshotProvider.captureScreenshot();
      //     },
      //     child: const Icon(Icons.camera_alt, size: 32, color: Colors.white),
      //   ),
    );
  }
}
