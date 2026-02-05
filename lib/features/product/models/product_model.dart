class Product {
  final String id;
  final String title;
  final String vendor;
  final String descriptionHtml;
  final List<String> images;
  final List<ProductVariant> variants;

  Product({
    required this.id,
    required this.title,
    required this.vendor,
    required this.descriptionHtml,
    required this.images,
    required this.variants,
  });

  // API'den gelen veriyi modele dönüştürme.
  factory Product.fromMap(Map<String, dynamic>? map) {
    if (map == null) throw Exception("Veri boş geldi");

    return Product(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      vendor: map['vendor'] ?? '',
      descriptionHtml: map['descriptionHtml'] ?? '',
      // Resimleri liste olarak çekme
      images: (map['images']?['edges'] as List?)
          ?.map((e) => e['node']['url'] as String)
          .toList() ?? [],
      // Varyantları modele dönüştürme
      variants: (map['variants']['edges'] as List?)
          ?.map((e) => ProductVariant.fromMap(e['node']))
          .toList() ?? [],
    );
  }
}

class ProductVariant {
  final String id;
  final String title;
  final double price;
  final String currencyCode;
  final bool availableForSale;

  ProductVariant({
    required this.id,
    required this.title,
    required this.price,
    required this.currencyCode,
    required this.availableForSale,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> map) {
    return ProductVariant(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      price: double.tryParse(map['price']['amount'].toString()) ?? 0.0,
      currencyCode: map['price']['currencyCode'] ?? 'TRY',
      availableForSale: map['availableForSale'] ?? false,
    );
  }
}