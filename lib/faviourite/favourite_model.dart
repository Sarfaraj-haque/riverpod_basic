import '../model/item_model.dart';
import 'fav_items.dart';

class FavouriteModel{
  final List<  FavItem> allItems;
  final List<FavItem> favItems;
  final String search;
  FavouriteModel({required this.allItems,required this.favItems,required this.search});

  FavouriteModel copyWith({List<FavItem>? allItems,List<FavItem>? favItems,String? search}){
    return FavouriteModel(allItems: allItems??this.allItems,favItems: favItems??this.favItems,search: search??this.search);
  }

}