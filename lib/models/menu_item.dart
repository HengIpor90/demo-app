class MenuItem {
  final String name;
  final String price;
  final String imageUrl;
  final bool isVip;
  final String category;
  final List<String> characteristics;

  MenuItem({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.isVip = false,
    required this.category,
    this.characteristics = const [],
  });
}