import 'package:equatable/equatable.dart';

abstract class Source extends Equatable {
  final String? id;
  final String name;

  const Source({this.id, required this.name});
}
