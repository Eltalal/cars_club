import 'package:flutter/material.dart';

class ImagePageView extends StatefulWidget {
  final List<String> images;

  const ImagePageView({required this.images});

  @override
  State<ImagePageView> createState() => _ImagePageViewState();
}

class _ImagePageViewState extends State<ImagePageView> {
  final PageController _controller = PageController();
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 240,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => index = i),
            itemBuilder: (_, i) => ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(widget.images[i], fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.images.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: index == i ? 16 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(index == i ? 1 : 0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        )
      ],
    );
  }
}
