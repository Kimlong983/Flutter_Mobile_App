import 'package:flutter/material.dart';
class DemoPratise extends StatefulWidget  {
  const DemoPratise({super.key});

  @override
  State<DemoPratise> createState() => _DemoPratiseState();
}

class _DemoPratiseState extends State<DemoPratise>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Controller for rotation animation
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat(); // repeat forever
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Strawberry",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              fontFamily: 'Roboto'
            )),
            SizedBox(
              height: 15,
            ),
            const Center(
              child: Text("The core of Flutter's\n "
                  "layout mechanism is widgets.\n "
                  "In Flutter, almost everything \n"
                  "is a widget—even layout models\n"
                  " are widgets.",textAlign: TextAlign.center,)
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Icon(Icons.star,size: 15),
                Icon(Icons.star,size: 15),
                Icon(Icons.star,size: 15),
                Icon(Icons.star,size: 15),
                Icon(Icons.star,size: 15),
                SizedBox(
                  width: 20,
                ),
                Text("170 Reviews")
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Icon(Icons.book),
                    Text("Book"),
                    Text("25 min")
                  ],
                ),
                SizedBox(
                  width: 15,
                ),
                Column(
                  children: [
                    Icon(Icons.watch),
                    Text("Cook"),
                    Text("1 hr")
                  ],
                ),
                SizedBox(
                  width: 15,
                ),
                Column(
                  children: [
                    Icon(Icons.restaurant),
                    Text("Feeds"),
                    Text("4-6")
                  ],
                )
              ],
            )
          ],
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/2.jpg",width: 200,height:200)
          ],
        )
      ],
    );
  }
}
