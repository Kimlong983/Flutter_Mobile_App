import 'package:flutter/material.dart';
class DemoColumnsWidget extends StatelessWidget {
  const DemoColumnsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.blueAccent,
          width: double.infinity,
          height: 150,
        ),
        Text("Hello World"),
        Icon(
          Icons.star,
          size: 32,
        ),
        Image.asset("assets/images/2.jpg",
        width: 150 ,
        height: 150,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [
                Icon(
                  Icons.star,
                ),
                Icon(
                    Icons.star
                ),
                Icon(
                    Icons.star
                )
              ],
            ),
            Text("173 Views")
          ],
        )
      ],
    );
  }
}
