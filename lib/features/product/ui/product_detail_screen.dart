import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:holly_palm/features/product/ui/widgets/product_image_slider.dart';
import 'package:holly_palm/features/product/state/product_notifier.dart';
import 'package:holly_palm/features/product/state/product_state.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productProvider);

    if (state.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (state.product == null) return const Scaffold(body: Center(child: Text("Ürün bulunamadı")));

    final product = state.product!;
    final selectedVariant = state.selectedVariant!;

    return Scaffold(
      appBar: AppBar(title: Text(product.vendor), centerTitle: true),
      // Body sadece kaydırılabilir alanı içerir
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImageSlider(images: product.images),
            _buildInfo(product, selectedVariant, state, ref),
            const Divider(),
            _buildDescription(product),
          ],
        ),
      ),
      // Buton sabitlendi
      bottomNavigationBar: _buildBottomButton(context, ref, state),
    );
  }

  Widget _buildInfo(product, variant, state, ref) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("${variant.price} ${variant.currencyCode}",
              style: const TextStyle(fontSize: 20, color: Colors.blueAccent, fontWeight: FontWeight.bold)),
          if (product.variants.length > 1 && product.variants.first.title != "Default Title") ...[
            const SizedBox(height: 20),
            const Text("Seçenekler", style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: List.generate(product.variants.length, (i) => ChoiceChip(
                label: Text(product.variants[i].title),
                selected: state.selectedVariantIndex == i,
                onSelected: (val) => val ? ref.read(productProvider.notifier).selectVariant(i) : null,
              )),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDescription(product) {
    return ExpansionTile(
      title: const Text("Ürün Hakkında", style: TextStyle(fontWeight: FontWeight.bold)),
      initiallyExpanded: true,
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: HtmlWidget(product.descriptionHtml.isEmpty ? "Açıklama yok" : product.descriptionHtml),
        ),
      ],
    );
  }

  Widget _buildBottomButton(context, ref, state) {
    final variant = state.selectedVariant!;
    return Container(
      padding: const EdgeInsets.all(20),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: variant.availableForSale && !state.isAddingToCart ? () => _add(context, ref) : null,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56)),
          child: state.isAddingToCart ? const CircularProgressIndicator(color: Colors.white) : Text(variant.availableForSale ? "SEPETE EKLE" : "STOKTA YOK"),
        ),
      ),
    );
  }

  void _add(context, ref) async {
    await ref.read(productProvider.notifier).addToCart();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Eklendi!")));
  }
}