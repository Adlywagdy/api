class ProductModel {
  final String name;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final int reviews;
  final String image;
  final String brand;
  ProductModel({
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.brand,
    required this.rating,
    required this.stock,
    required this.reviews,
  });

  factory ProductModel.fromapi(Map<String, dynamic> productmap) {
    return ProductModel(
      name: productmap["name"],
      image: productmap["image"],
      description: productmap["description"],
      price: productmap["price"],
      brand: productmap["brand"],
      rating: productmap["rating"],
      stock: productmap["stock"],
      reviews: productmap["reviews"],
    );
  }
  static List<ProductModel> convertAPiListtousermodellist(
    List<dynamic> aPiList,
  ) {
    return aPiList.map((e) {
      return ProductModel.fromapi(e);
    }).toList();
  }
}
