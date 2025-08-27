/// productId : "10001001"
/// description : "60diamond"
/// current : "USD"
/// price : "1000000"

class MineProductEntity {
  MineProductEntity({
      this.id,
      this.description, 
      this.currency,
      this.price,
      this.name,
      this.diamond});

  MineProductEntity.fromJson(dynamic json) {
    id = json['id'];
    description = json['description'];
    currency = json['currency'];
    price = json['price'];
    name = json['name'];
    diamond = json['diamond'];
  }
  String? id;
  String? description;
  String? currency;
  String? price;
  String? name;
  String? diamond;
  MineProductEntity copyWith({  String? id,
  String? description,
  String? current,
  String? price,
  String? name,
  String? diamond,
}) => MineProductEntity(  id: id ?? this.id,
  description: description ?? this.description,
    currency: currency ?? this.currency,
  price: price ?? this.price,
  name: name ?? this.name,
  diamond: diamond ?? this.diamond,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['description'] = description;
    map['currency'] = currency;
    map['price'] = price;
    map['name'] = name;
    map['diamond'] = diamond;
    return map;
  }

}