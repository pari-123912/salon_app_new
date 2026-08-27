part of '../core.dart';

extension $NullableIterableExtension<T> on Iterable<T>? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNullOrNotEmpty => this != null && this!.isNotEmpty;


  List<T> takeLast(int count) {
    if (this == null || this!.isEmpty) {
      return [];
    }

    final list = this!.toList();

    if (list.length <= count) {
      return list;
    }

    return list.sublist(list.length - count);
  }
  List<T> takeFirst(int count) {
    if (this == null || this!.isEmpty) {
      return [];
    }

    final list = this!.toList();

    if (list.length <= count) {
      return list;
    }

    return list.sublist(0, count);
  }
}

