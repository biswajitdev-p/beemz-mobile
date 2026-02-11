import 'package:equatable/equatable.dart';

class CachedResponse extends Equatable {
  final dynamic data;
  final DateTime createAt;

  const CachedResponse({required this.data, required this.createAt});

  @override
  List<Object?> get props => [data, createAt];
}
