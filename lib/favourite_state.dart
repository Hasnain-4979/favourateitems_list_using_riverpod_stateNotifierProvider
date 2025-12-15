import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:favourates_list/item.dart';

class FavouriteState {
  final List<Item> allItem;
  final List<Item> filterItems;
  final String search;

  FavouriteState({
    required this.allItem,
    required this.filterItems,
    required this.search,
  });
 
  FavouriteState copyWith({
    List<Item>? allItem,
    List<Item>? filterItems,
    String? search,
  }) {
    return FavouriteState(
      allItem: allItem ?? this.allItem,
      filterItems: filterItems ?? this.filterItems,
      search: search ?? this.search,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allItem': allItem.map((x) => x.toMap()).toList(),
      'filterItems': filterItems.map((x) => x.toMap()).toList(),
      'search': search,
    };
  }

 factory FavouriteState.fromMap(Map<String, dynamic> map) {
    return FavouriteState(
      allItem: List<Item>.from(map['allItem'].map((x) => Item.fromMap(x))),
      filterItems: List<Item>.from(
        map['filterItems'].map((x) => Item.fromMap(x)),
      ),
      search: map['search'],
    );
  }


  String toJson() => json.encode(toMap());

  factory FavouriteState.fromJson(String source) => FavouriteState.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'FavouriteState(allItem: $allItem, filterItems: $filterItems, search: $search)';

  @override
  bool operator ==(covariant FavouriteState other) {
    if (identical(this, other)) return true;
  
    return 
      listEquals(other.allItem, allItem) &&
      listEquals(other.filterItems, filterItems) &&
      other.search == search;
  }

  @override
  int get hashCode => allItem.hashCode ^ filterItems.hashCode ^ search.hashCode;
}
