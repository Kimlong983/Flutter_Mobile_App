import 'package:flutter/material.dart';
import 'package:flutter_mobile_application/grid_view_count_widget.dart';
import 'package:flutter_mobile_application/grid_view_extent_widget.dart';

class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
  List<String> imageList = [];
  bool isExtent = true;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  _initData() {
    imageList.add("assets/images/3.jpg");
    imageList.add("assets/images/4.jpg");
    imageList.add("assets/images/5.jpg");
    imageList.add("assets/images/6.jpg");
    imageList.add("assets/images/3.jpg");
    imageList.add("assets/images/4.jpg");
    imageList.add("assets/images/5.jpg");
    imageList.add("assets/images/6.jpg");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,
        onPressed: () {
          setState(() {
            isExtent = !isExtent;
          });
        },
        child: isExtent
            ? const Icon(Icons.ac_unit, color: Colors.white)
            : const Icon(Icons.star, color: Colors.white),
      ),

      backgroundColor: Colors.white,

      appBar: AppBar(
        title:Text(
          "Grid View Screen",
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.orange,
      ),

      body: isExtent
          ? GridViewExtentWidget(listImages:imageList,)
          : GridViewCountWidget(listImages: imageList,),
    );
  }

  // _gridViewExtent(List<String> listImages) {
  //   return GridView.extent(
  //     padding: const EdgeInsets.all(5),
  //     maxCrossAxisExtent: 150,
  //     crossAxisSpacing: 5,
  //     mainAxisSpacing: 5,
  //     children: List.generate(listImages.length, (index) {
  //       return Image.asset(listImages[index]);
  //     }),
  //   );
  // }

  // _gridViewCount(List<String> listImages) {
  //   return GridView.count(
  //     crossAxisCount: 2,
  //     mainAxisSpacing: 5,
  //     crossAxisSpacing: 5,
  //     padding: const EdgeInsets.all(5),
  //     children: List.generate(listImages.length, (index) {
  //       return Image.asset(listImages[index]);
  //     }),
  //   );
  // }
}