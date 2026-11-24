import 'package:flutter/material.dart';

/// Imagine de pe internet cu placeholder la incarcare si la eroare.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    required this.size,
    this.circle = false,
    this.radius = 8,
  });

  final String url;
  final double size;
  final bool circle;
  final double radius;

  Widget _placeholder() => Container(
        width: size,
        height: size,
        color: const Color(0xFFDADADA),
        alignment: Alignment.center,
        child: Icon(Icons.person, size: size * 0.5, color: Colors.white),
      );

  @override
  Widget build(BuildContext context) {
    final image = Image.network(
      url,
      width: size,
      height: size,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _placeholder(),
      errorBuilder: (context, error, stack) => _placeholder(),
    );
    return circle
        ? ClipOval(child: image)
        : ClipRRect(borderRadius: BorderRadius.circular(radius), child: image);
  }
}
