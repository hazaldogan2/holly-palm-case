import 'package:graphql_flutter/graphql_flutter.dart';
import '../models/product_model.dart';
import '../core/shopify_client.dart';
import 'queries.dart';

class ShopifyService {
  // Client'ı core katmanından alıyor (token/url değişirse tek yerden yönetilir)
  final GraphQLClient _client = ShopifyClient.getClient();

  Future<Product> fetchFirstProduct() async {
    // Sorguyu çağırır
    final QueryOptions options = QueryOptions(document: gql(getFirstProductQuery));

    final QueryResult result = await _client.query(options);

    if (result.hasException) {
      throw Exception("API Bağlantı Hatası: ${result.exception.toString()}");
    }

    final List? edges = result.data?['products']['edges'];

    if (edges == null || edges.isEmpty) {
      throw Exception("Mağazada gösterilecek ürün bulunamadı.");
    }

    final data = edges[0]['node'];
    return Product.fromMap(data);
  }

  // İleride liste çekmek için
  Future<List<Product>> fetchAllProducts() async {
    return [];
  }
}