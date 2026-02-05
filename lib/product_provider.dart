import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/product/models/product_model.dart';

// UI'ın dinleyeceği ana state yapısı
class ProductState {
  final Product? product;
  final int selectedVariantIndex;
  final bool isLoading;
  final bool isAddingToCart;

  ProductState({
    this.product,
    this.selectedVariantIndex = 0,
    this.isLoading = false,
    this.isAddingToCart = false,
  });

  // Seçili varyantı almak için getter
  ProductVariant? get selectedVariant =>
      product != null ? product!.variants[selectedVariantIndex] : null;

  ProductState copyWith({Product? product, int? selectedVariantIndex, bool? isLoading, bool? isAddingToCart}) {
    return ProductState(
      product: product ?? this.product,
      selectedVariantIndex: selectedVariantIndex ?? this.selectedVariantIndex,
      isLoading: isLoading ?? this.isLoading,
      isAddingToCart: isAddingToCart ?? this.isAddingToCart,
    );
  }
}

// StateNotifier
class ProductNotifier extends StateNotifier<ProductState> {
  ProductNotifier() : super(ProductState(isLoading: true));

  void setProduct(Product product) {
    state = state.copyWith(product: product, isLoading: false);
  }

  // Varyant değiştiğinde UI state üzerinden anlık güncellenir
  void selectVariant(int index) {
    state = state.copyWith(selectedVariantIndex: index);
  }

  // Optimistic UI- Sepete ekleme
  Future<void> addToCart() async {
    final previousState = state; // Hata durumunda geri dönmek için

    state = state.copyWith(isAddingToCart: true);

    try {
      await Future.delayed(const Duration(seconds: 1));
      state = state.copyWith(isAddingToCart: false);
    } catch (e) {
      state = previousState;
      rethrow;
    }
  }
}

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((ref) => ProductNotifier());