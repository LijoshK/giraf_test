import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'constants.dart';



void getShowMessage(String message, String type) {
  Color backgroundColor = Colors.green;
  IconData icon = Icons.check_circle;
  String title = "Success";

  switch (type) {
    case "Error":
      title = "Heads Up";
      backgroundColor = Colors.red.withValues(alpha: 0.8);
      icon = Icons.error;
      break;
    case "Success":
      title = "Heads Up";
      backgroundColor = Colors.green;
      icon = Icons.check_circle;
      break;
    case "Warning":
      title = "Heads Up";
      backgroundColor = Colors.orange;
      icon = Icons.warning;
      break;
    case "Info":
      title = "Heads Up";
      backgroundColor = Colors.blue;
      icon = Icons.info;
  }

  // Show the Snackbar

  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    icon: Icon(icon),
    colorText: Colors.white,
  );
}

class loader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: primaryColor));
  }
}
//
// class common_button2 extends StatelessWidget {
//   final VoidCallback? onPressed;
//   final Widget child;
//   final Color bg;
//   final BorderRadius? borderRadius;
//   final double? width;
//   final double height;
//
//   const common_button2({Key? key, required this.onPressed, required this.child, required this.bg, this.borderRadius, this.width, this.height = 60.0}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final borderRadius = this.borderRadius ?? BorderRadius.circular(0);
//     return Stack(
//       children: [
//         Container(
//           decoration: BoxDecoration(color: bg, borderRadius: borderRadius),
//           width: width,
//           height: height,
//           alignment: Alignment.center,
//           // padding: EdgeInsets.all(18),
//           child: child,
//         ),
//
//         Positioned.fill(
//           child: Material(
//             color: Colors.transparent,
//             child: InkWell(borderRadius: borderRadius, onTap: onPressed),
//           ),
//         ),
//       ],
//     );
//   }
// }
