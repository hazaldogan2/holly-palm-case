import 'package:flutter/material.dart';

class ProductImageSlider extends StatefulWidget {
  final List<String> images;
  const ProductImageSlider({super.key, required this.images});

  @override
  State<ProductImageSlider> createState() => _ProductImageSliderState();
}

class _ProductImageSliderState extends State<ProductImageSlider> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    // Eğer resim hiç yoksa boş dönmesin, placeholder gösterir
    if (widget.images.isEmpty) return const SizedBox(height: 400, child: Icon(Icons.image));

    // Test için; eğer sadece 1 resim varsa, slider'ın dönmesi için listeyi 3'e tamamlıyor.
    final int displayCount = widget.images.length == 1 ? 3 : widget.images.length;

    return Column(
      children: [
        SizedBox(
          height: 400,
          child: PageView.builder(
            itemCount: displayCount,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              // Eğer 1 resim varsa her sayfa aynı resmi gösterir, çok resim varsa sırasıyla gösterir.
              final imagePath = widget.images.length == 1
                  ? widget.images[0]
                  : widget.images[index];

              return Image.network(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Center(child: Icon(Icons.broken_image)),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        // Indicators her zaman 3 nokta veya resim sayısı kadar nokta gösterir
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(displayCount, (index) => _buildIndicator(index)),
        ),
      ],
    );
  }

  Widget _buildIndicator(int index) {
    bool isActive = _currentPage == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}