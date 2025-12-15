import 'package:favourates_list/favourite_state.dart';
import 'package:favourates_list/item.dart';
import 'package:flutter_riverpod/legacy.dart';

final favouriteProvider = StateNotifierProvider<FavouriteNotifier,FavouriteState>((ref) {
  return FavouriteNotifier();
  });

class FavouriteNotifier extends StateNotifier<FavouriteState>{
  FavouriteNotifier(): super(FavouriteState(allItem: [], filterItems: [], search: ''));

  void addItem(){
    List<Item> item = [
      Item(name: 'Ali', id: 1, favourite: true),
      Item(name: 'Hassan', id: 11, favourite: true),
      Item(name: 'Hussain', id: 12, favourite: true),
      Item(name: 'Zar', id: 14, favourite: true),
      Item(name: 'Zaid', id: 5, favourite: true),
    ];
    state = state.copyWith(allItem: item.toList(),filterItems: item.toList());
  }
  
 void favourite(String option) {
    state = state.copyWith(filterItems: _favouriteItem(state.allItem, option));
  }

  List<Item> _favouriteItem(List<Item> items, String option) {
    if (option == 'All') return items;
    return items.where((item) => item.favourite).toList();
  }

  void filterList(String search) {
    state = state.copyWith(
      search: search,
      filterItems: _filterItems(state.allItem, search),
    );
  }

  List<Item> _filterItems(List<Item> items, String search) {
    if (search.isEmpty) return items;
    return items
        .where((item) => item.name.toLowerCase().contains(search.toLowerCase()))
        .toList();
  }

void toggleFavourite(int id) {
    final updatedAllItems = state.allItem.map((item) {
      if (item.id == id) {
        return item.copyWith(favourite: !item.favourite);
      }
      return item;
    }).toList();

    final updatedFilterItems = state.filterItems.map((item) {
      if (item.id == id) {
        return item.copyWith(favourite: !item.favourite);
      }
      return item;
    }).toList();

    state = state.copyWith(
      allItem: updatedAllItems,
      filterItems: updatedFilterItems,
    );
  }
}  