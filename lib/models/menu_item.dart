class MenuItem {
  final String title;
  final String imageUrl;
  final double price;

  MenuItem({required this.title, required this.imageUrl, required this.price});

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      title: json['title'],
      imageUrl: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }
}
