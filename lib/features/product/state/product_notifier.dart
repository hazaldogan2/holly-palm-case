import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'product_state.dart';
import '../data/shopify_service.dart';

// UI katmanının için global provider
final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  return ProductNotifier();
});

class ProductNotifier extends StateNotifier<ProductState> {
  ProductNotifier() : super(ProductState(isLoading: true));

  // UI doğrudan state üzerinden render edilir
  void selectVariant(int index) {
    state = state.copyWith(selectedVariantIndex: index);
  }

  // Optimistic UI ile Sepete Ekleme- zorunlu
  Future<void> addToCart() async {
    final currentVariant = state.selectedVariant;
    if (currentVariant == null) return;

    // 1: API başarısız olursa mevcut durum yedeklenir (geri dönmek için)
    final previousState = state;

    // 2: UI anında güncellenir(cartCount artırılır ve loading başlatılır)
    state = state.copyWith(
      cartCount: state.cartCount + 1,
      isAddingToCart: true,
    );

    try {
      // 3: API çağrısı arka planda simüle edilir
      await Future.delayed(const Duration(seconds: 1));

      // Başarılı olursa işlem durumunu kapatıyoruz
      state = state.copyWith(isAddingToCart: false);
    } catch (e) {
      // 4: Hata durumunda state anında geri alınır
      state = previousState;
      rethrow;
    }
  }

  // Başlangıçta ürünü yükleme metodu (Service entegrasyonu için)
  void setProduct(dynamic product) {
    state = state.copyWith(product: product, isLoading: false);
  }
}