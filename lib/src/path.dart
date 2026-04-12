part of 'shelfy.dart';

/// A helper class to create paths
class Path {
  final Object part1;
  final Object? part2;
  final Object? part3;
  final Object? part4;
  final Object? part5;
  final Object? part6;
  final Object? part7;
  final Object? part8;
  final Object? part9;
  final Object? part10;
  final Object? part11;
  final Object? part12;
  final Object? part13;
  final Object? part14;
  final Object? part15;

  const Path(
    this.part1, [
    this.part2,
    this.part3,
    this.part4,
    this.part5,
    this.part6,
    this.part7,
    this.part8,
    this.part9,
    this.part10,
    this.part11,
    this.part12,
    this.part13,
    this.part14,
    this.part15,
  ]);

  @override
  String toString() {
    final parts = <Object>[
      part1,
      ?part2,
      ?part3,
      ?part4,
      ?part5,
      ?part6,
      ?part7,
      ?part8,
      ?part9,
      ?part10,
      ?part11,
      ?part12,
      ?part13,
      ?part14,
      ?part15,
    ];
    final stringParts = parts
        .where((part) => part is String || part is Part)
        .map((part) => part is Part ? part.toString() : part)
        .whereType<String>()
        .map((part) => part.trim())
        .toList();
    final path = stringParts.join('/');
    return path.startsWith('/') ? path : '/$path';
  }
}

abstract class Part {
  final String name;
  final RegExp regex;
  const Part(this.name, this.regex);

  @override
  String toString() => '<$name|${regex.pattern}>';
}

/// A helper class to create int part
final class IntPart extends Part {
  IntPart(String name) : super(name, RegExp('[0-9]+'));
}

/// A helper class to create double part
final class DoublePart extends Part {
  DoublePart(String name) : super(name, RegExp(r'\d+.\d+'));
}

/// A helper class to create UUID part
final class UuidPart extends Part {
  UuidPart(String name)
    : super(name, RegExp(r'\w{8}-\w{4}-\w{4}-\w{4}-\w{12}'));
}
