import 'package:flutter/material.dart';
import 'package:workout_application/core.dart';

class OptionWidget extends StatelessWidget {
  final String state, detail;
  final bool enable;
  final Function() onTap;
  const OptionWidget(
      {super.key,
      required this.state,
      required this.detail,
      required this.enable,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            height: 180,
            width: 150,
            decoration: BoxDecoration(
              color: kSecondColor,
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(offset: Offset(3, 3), blurRadius: 8, spreadRadius: 5),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Text(
                    state,
                    style: const TextStyle(
                      color: kFirstColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Text(
                    detail,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 15,
            right: 20,
            child: Container(
              height: 35,
              width: 35,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Color(0xFF373850)),
              child: enable
                  ? const Center(
                      child: Icon(
                        Icons.done,
                        color: kFirstColor,
                      ),
                    )
                  : const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}
