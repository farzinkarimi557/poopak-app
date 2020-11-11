import 'package:flutter/material.dart';
import 'package:svg_path_parser/svg_path_parser.dart';

List<List<dynamic>> paths = [
  [
    'a',
    'M139.592 35.0798C153.526 19.063 180 0 180 0H0V94.1031C0 94.1031 17.455 94.0784 28.5 86.5C38.7361 79.4765 39.8126 76.2309 46 62C51 50.5 52.2948 44.1907 62.5 40C65.0729 38.9434 72.6538 39.5 75.5 43.5C78.3461 47.5 79.6399 55.7042 73 65C68 72 61.3489 79 65.0729 87.978C70.2669 100.5 94.4966 97.3199 107.58 80.7393C120 65 126.997 49.5572 139.592 35.0798Z',
    Color(0xff8C8AE5)
  ]
];

class PathClipper extends CustomClipper<Path> {
  Path path = Path();

  @override
  Path getClip(Size size) {
    path = parseSvgPath(paths[0][1]);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
