import 'package:flutter/material.dart';
import 'baseStats.dart';


class PokedexModel {
  final String name;
  final int number;
  final String imageUrl;
  final Color color;

  final List<String> types;
  final BaseStats baseStats;
  final String description;
  final double height;
  final double weight;
  final String move;

  PokedexModel({
    required this.name,
    required this.number,
    required this.imageUrl,
    required this.color,
    required this.types,
    required this.baseStats,
    required this.description,
    required this.height,
    required this.weight,
    required this.move,
  });
}
