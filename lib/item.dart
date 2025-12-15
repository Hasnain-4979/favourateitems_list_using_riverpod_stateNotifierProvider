import 'dart:convert';

class Item {
  final String name;
  final int id;
  final bool favourite;

  Item({
    required this.name,
    required this.id,
    required this.favourite,
  });

  Item copyWith({
    String? name,
    int? id,
    bool? favourite,
  }) {
    return Item(
      name: name ?? this.name,
      id: id ?? this.id,
      favourite: favourite ?? this.favourite,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'id': id,
      'favourite': favourite,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      name: map['name'] as String,
      id: map['id'] as int,
      favourite: map['favourite'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory Item.fromJson(String source) => Item.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Item(name: $name, id: $id, favourite: $favourite)';

  @override
  bool operator ==(covariant Item other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.id == id &&
      other.favourite == favourite;
  }

  @override
  int get hashCode => name.hashCode ^ id.hashCode ^ favourite.hashCode;
}
