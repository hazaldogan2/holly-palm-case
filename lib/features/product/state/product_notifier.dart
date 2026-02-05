import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'product_state.dart';
import '../data/shopify_service.dart';
import '../models/product_model.dart';

// Dependency Injection: Service'i dışarıdan veriyoruz (Test edilebilirlik için)
final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  return ProductNotifier(ShopifyService());
});

class ProductNotifier extends StateNotifier<ProductState> {
  final ShopifyService _shopifyService;

  // Constructor'da service'i alır
  ProductNotifier(this._shopifyService) : super(ProductState(isLoading: true));

  void selectVariant(int index) {
    state = state.copyWith(selectedVariantIndex: index);
  }

  Future<void> addToCart() async {
    final currentVariant = state.selectedVariant;
    if (currentVariant == null) return;

    // 1. Durumu yedekle
    final previousState = state;

    // 2. Optimistic Update (UI anında güncellenmesi için)
    state = state.copyWith(
      cartCount: state.cartCount + 1,
      isAddingToCart: true,
      error: null,
    );

    try {
      // 3. API çağrısı
      await Future.delayed(const Duration(seconds: 1));
      // await _shopifyService.addToCart(currentVariant.id);

      state = state.copyWith(isAddingToCart: false);
    } catch (e) {
      // 4. Hata yönetimi (State geri alınır)
      state = previousState.copyWith(
        error: "Sepete eklenirken bir hata oluştu. Lütfen tekrar deneyin.",
      );
    }
  }

  void setProduct(Product product) {
    state = state.copyWith(product: product, isLoading: false);
  }
}