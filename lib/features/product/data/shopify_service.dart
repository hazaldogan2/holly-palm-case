import 'package:graphql_flutter/graphql_flutter.dart';
import '../models/product_model.dart';

class ShopifyService {
  // Client direkt burada tanımlandı, dosya yolu hatalarını giderilmiş oldu.
  static GraphQLClient getClient() {
    final HttpLink httpLink = HttpLink(
      'https://hollypalm-test.myshopify.com/api/2024-01/graphql.json',
    );

    final AuthLink authLink = AuthLink(
      getToken: () async => '00e75e3bfd60f9cbb0d4f357c372d2b0',
      headerKey: 'X-Shopify-Storefront-Access-Token',
    );

    final Link link = authLink.concat(httpLink);

    return GraphQLClient(
      cache: GraphQLCache(),
      link: link,
    );
  }

  final GraphQLClient _client = getClient();

  Future<Product> fetchFirstProduct() async {
    const String getFirstProductQuery = r'''
      query {
        products(first: 1) {
          edges {
            node {
              id
              title
              vendor
              descriptionHtml
              images(first: 5) { edges { node { url } } }
              variants(first: 10) {
                edges {
                  node {
                    id
                    title
                    availableForSale
                    price { amount currencyCode }
                  }
                }
              }
            }
          }
        }
      }
    ''';

    final QueryOptions options = QueryOptions(document: gql(getFirstProductQuery));
    final QueryResult result = await _client.query(options);

    if (result.hasException) {
      throw Exception("API Bağlantı Hatası: ${result.exception.toString()}");
    }

    final List? edges = result.data?['products']['edges'];
    if (edges == null || edges.isEmpty) throw Exception("Mağazada ürün bulunamadı.");

    final data = edges[0]['node'];
    return Product.fromMap(data);
  }

  // Liste için metod - gerekirse diye.
  Future<List<Product>> fetchAllProducts() async {
    return [];
  }
}