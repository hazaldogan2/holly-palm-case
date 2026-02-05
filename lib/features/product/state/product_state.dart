import '../models/product_model.dart';

class ProductState {
  final Product? product;
  final int selectedVariantIndex;
  final bool isLoading;
  final String? error;

  // Optimistic UI ve Sepet Badge yönetimi için
  final bool isAddingToCart;
  final int cartCount;

  ProductState({
    this.product,
    this.selectedVariantIndex = 0,
    this.isLoading = false,
    this.error,
    this.isAddingToCart = false,
    this.cartCount = 0,
  });

  // Seçili varyantı state üzerinden anlık döndürür
  ProductVariant? get selectedVariant =>
      product != null && product!.variants.isNotEmpty
          ? product!.variants[selectedVariantIndex]
          : null;

  // Immutability korur
  ProductState copyWith({
    Product? product,
    int? selectedVariantIndex,
    bool? isLoading,
    String? error,
    bool? isAddingToCart,
    int? cartCount,
  }) {
    return ProductState(
      product: product ?? this.product,
      selectedVariantIndex: selectedVariantIndex ?? this.selectedVariantIndex,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAddingToCart: isAddingToCart ?? this.isAddingToCart,
      cartCount: cartCount ?? this.cartCount,
    );
  }
}