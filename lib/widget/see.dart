import 'package:flutter/material.dart';

class SeeMoreText extends StatefulWidget {
  final String text;
  final int trimLines;

  const SeeMoreText({
    super.key,
    required this.text,
    this.trimLines = 2,
  });

  @override
  State<SeeMoreText> createState() => _SeeMoreTextState();
}

class _SeeMoreTextState extends State<SeeMoreText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: isExpanded ? null : widget.trimLines,
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        InkWell(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? "See less" : "See more",
            style: const TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
