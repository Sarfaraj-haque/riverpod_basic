class FavItem{
  int id;
  String name;
  bool favourite;
  FavItem({required this.id,required this.name,required this.favourite});
  FavItem copyWith({int? id, String? name, bool? favourite}){
    return FavItem(id: id??this.id,name: name??this.name,favourite: favourite??this.favourite);
  }

}
