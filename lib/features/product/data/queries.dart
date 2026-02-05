const String getProductQuery = r'''
  query getProductDetail($id: ID!) {
    product(id: $id) {
      id
      title
      vendor
      descriptionHtml
      images(first: 5) {
        edges {
          node {
            url
          }
        }
      }
      variants(first: 10) {
        edges {
          node {
            id
            title
            availableForSale
            price {
              amount
              currencyCode
            }
          }
        }
      }
    }
  }
''';