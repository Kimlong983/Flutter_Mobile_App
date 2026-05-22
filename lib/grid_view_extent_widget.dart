import 'package:flutter/material.dart';
class GridViewExtentWidget extends StatelessWidget {
  List<String> listImages;

  GridViewExtentWidget({super.key, required this.listImages});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      padding: const EdgeInsets.all(5),
      maxCrossAxisExtent: 150,
      crossAxisSpacing: 5,
      mainAxisSpacing: 5,
      children: List.generate(listImages.length, (index) {
        return Image.asset(listImages[index]);
      }),
    );
  }
}