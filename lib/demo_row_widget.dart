import 'package:flutter/material.dart';

class DemoRowWidget extends StatelessWidget {
  const DemoRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 250,
          color: Colors.red,
        ),
        SizedBox(
          width: 20,
        ),
        Container(
          width: 100,
          height: 250,
          color: Colors.green,
        ),
        SizedBox(
          width: 20,
        ),
        Container(
          width: 100,
          height: 250,
          color: Colors.red,
        ),
      ],
    );
  }
}
