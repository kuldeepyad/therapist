import 'package:flutter/material.dart';

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0.0, size.height * 0.5);

    // First curve
    var firstControlPoint = Offset(size.width * 0.16, size.height * 0.75);
    var firstEndPoint = Offset(size.width * 0.32, size.height * 0.5);
    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);

    // Second curve
    var secondControlPoint = Offset(size.width * 0.48, size.height * 0.25);
    var secondEndPoint = Offset(size.width * 0.64, size.height * 0.5);
    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    // Third curve (Slightly deeper but matching)
    var thirdControlPoint = Offset(size.width * 0.80, size.height * 0.95); // Slightly deeper
    var thirdEndPoint = Offset(size.width, size.height * 0.5);
    path.quadraticBezierTo(thirdControlPoint.dx, thirdControlPoint.dy,
        thirdEndPoint.dx, thirdEndPoint.dy);

    // Closing the path
    path.lineTo(size.width, 0.0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
