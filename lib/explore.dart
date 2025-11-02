import 'package:flutter/widgets.dart';

class Explore {
  final String id;
  final String image;
  final String title;
  final Color color;

  const Explore({
    required this.id,
    required this.image,
    required this.title,
    required this.color,
  });

  @override
  List<Object> get props => [id, image, title, color];
}
