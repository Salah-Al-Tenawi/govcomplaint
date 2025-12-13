class ItemDrop {
  final int id;
  final String name;

  ItemDrop({required this.id, required this.name});

  factory ItemDrop.fromJson(Map<String, dynamic> json) {
    return ItemDrop(
      id: json['id'],
      name: json['name'],
    );
  }
}
