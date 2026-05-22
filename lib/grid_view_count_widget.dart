import 'package:flutter/material.dart';
class GridViewCountWidget extends StatelessWidget {
  List<String> listImages;
  GridViewCountWidget({super.key,required this.listImages});

  @override
  Widget build(BuildContext context) {
      return GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 5,
        crossAxisSpacing: 5,
        padding: const EdgeInsets.all(5),
        children: List.generate(listImages.length, (index) {
          return Image.asset(listImages[index]);
        }),
      );
    }
  }