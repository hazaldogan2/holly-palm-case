import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/product/ui/product_detail_screen.dart';
import 'features/product/data/shopify_service.dart';
import 'features/product/models/product_model.dart';
import 'package:holly_palm/features/product/state/product_notifier.dart';
import 'package:holly_palm/features/product/state/product_state.dart';

void main() {
  runApp(const ProviderScope(child: HollyPalmApp()));
}

class HollyPalmApp extends ConsumerStatefulWidget {
  const HollyPalmApp({super.key});

  @override
  ConsumerState<HollyPalmApp> createState() => _HollyPalmAppState();
}

class _HollyPalmAppState extends ConsumerState<HollyPalmApp> {
  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      final shopifyService = ShopifyService();
      // Test için lk ürünü çektim
      final product = await shopifyService.fetchFirstProduct();
      ref.read(productProvider.notifier).setProduct(product);
    } catch (e) {
      debugPrint("Veri yükleme hatası: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ProductDetailScreen(),
    );
  }
}