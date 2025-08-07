import 'package:flutter/material.dart';


class ChatBubbleSentClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double factor = 10.0;
    path.lineTo(size.width, 0);
    path.lineTo( size.width - factor,factor);
    path.lineTo(size.width - factor, size.height - factor);
    path.quadraticBezierTo(size.width - factor, size.height, size.width - (factor * 2), size.height);
    path.lineTo(factor , size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - factor);
    path.lineTo(0, factor);
    path.quadraticBezierTo(0, 0, factor, 0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


class ChatBubbleReceivedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    double factor = 10.0;
    path.lineTo(0, 0);
    path.lineTo(factor, factor);
    path.lineTo(factor, size.height - factor);
    path.quadraticBezierTo(
        factor, size.height, factor * 2, size.height); // Control point changed
    path.lineTo(size.width - factor, size.height);
    path.quadraticBezierTo(
        size.width, size.height, size.width, size.height - factor);
    path.lineTo(size.width, factor);
    path.quadraticBezierTo(size.width, 0, size.width - factor, 0);
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


