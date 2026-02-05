const String getProductDetailQuery = r'''
  query getProductDetail($id: ID!) {
    product(id: $id) {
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
''';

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