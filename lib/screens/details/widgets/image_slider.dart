import 'package:flutter/material.dart';

class ImageSlider extends StatelessWidget {
  final List<String> images;

  const ImageSlider({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return Container(
        height: 220,
        alignment: Alignment.center,
        child: const Icon(
          Icons.person,
          size: 100,
        ),
      );
    }

    return SizedBox(
      height: 230,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                images[index],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}
