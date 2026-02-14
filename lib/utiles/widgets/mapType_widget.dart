import 'package:flutter/material.dart';

class MaptypeWidget extends StatelessWidget {
  final String img, titel;
  final VoidCallback? onTap;
  final bool isColor;
  const MaptypeWidget({
    super.key,
    required this.img,
    required this.titel,
    this.onTap,
    required this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 80,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                color: isColor
                    ? const Color.fromARGB(255, 156, 213, 234)
                    : Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(4),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(8),
                child: Image.asset(img, width: 80, fit: BoxFit.cover),
              ),
            ),
          ),
        ),
        Text(
          titel,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
