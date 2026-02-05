import 'package:graphql_flutter/graphql_flutter.dart';

class ShopifyClient {
  static const String _host = 'hollypalm-test.myshopify.com';
  static const String _token = '00e75e3bfd60f9cbb0d4f357c372d2b0';

  static HttpLink get httpLink => HttpLink(
    'https://$_host/api/2024-01/graphql.json',
    defaultHeaders: {
      'X-Shopify-Storefront-Access-Token': _token,
    },
  );

  static GraphQLClient getClient() => GraphQLClient(
    link: httpLink,
    cache: GraphQLCache(),
  );
}