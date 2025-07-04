import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basic/faviourite/favourite_model.dart';

import '../model/item_model.dart';
import 'fav_items.dart';

final favProvider=StateNotifierProvider<FavNotifier,FavouriteModel>((ref)=>FavNotifier());

class FavNotifier extends StateNotifier<FavouriteModel>{
  FavNotifier():super(FavouriteModel(allItems: [], favItems:[], search: ''));
void addItem(){
  List<FavItem>items=[
    FavItem(favourite: false,id: 1,name: 'Mobile'),
    FavItem(favourite: true,id: 2,name: 'Chocolate'),
    FavItem(favourite: false,id: 3,name: 'Ice cream'),
    FavItem(favourite: true,id: 4,name: 'Electronic'),
    FavItem(favourite: false,id: 5,name: 'Concrete'),
    FavItem(favourite: true,id: 6,name: 'Redis'),
    FavItem(favourite: false,id: 7,name: 'Number'),
  ];
  state=state.copyWith(allItems: items.toList(),favItems: items.toList(),search: '');
}
  
  
}