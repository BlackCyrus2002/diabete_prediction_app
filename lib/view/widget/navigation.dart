import 'package:animator/animator.dart';
import 'package:flutter/material.dart';

class Navigation extends StatelessWidget {
  const Navigation({super.key, required this.currentPage, required this.state});

  final int currentPage;
  final bool state;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Animator(
          tween: currentPage == 0
              ? Tween<double>(begin: 5, end: 10)
              : Tween<double>(begin: 10, end: 7),
          curve: Curves.easeInOut,
          cycles: 1,
          duration: Duration(seconds: 1),
          builder: (context, animation, child) {
            return ClipRRect(
              child: Container(
                margin: EdgeInsets.only(
                  top: 10,
                  left: 10,
                  right: 10,
                  bottom: 10,
                ),
                padding: EdgeInsets.all(currentPage == 0 ? 3 : 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.5),
                      spreadRadius: currentPage == 0 ? 5 : 4,
                      blurRadius: 7,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: currentPage == 0 ? animation.value.toDouble() : 7,
                  backgroundColor: Colors.green.withValues(alpha: 0.7),
                ),
              ),
            );
          },
        ),
        Animator(
          tween: currentPage == 1
              ? Tween<double>(begin: 7, end: 10)
              : Tween<double>(begin: 10, end: 7),
          curve: Curves.easeInOut,
          cycles: 1,
          duration: Duration(seconds: 1),
          builder: (context, animation, child) {
            return ClipRRect(
              child: Container(
                margin: EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
                padding: EdgeInsets.all(currentPage == 1 ? 3 : 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.5),
                      spreadRadius: currentPage == 1 ? 5 : 4,
                      blurRadius: 7,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: currentPage == 1 ? 10 : 7,
                  backgroundColor: Colors.green.withValues(alpha: 0.7),
                ),
              ),
            );
          },
        ),

        Animator(
          tween: currentPage == 2
              ? Tween<double>(begin: 5, end: 10)
              : Tween<double>(begin: 10, end: 7),
          curve: Curves.easeInOut,
          cycles: 1,
          duration: Duration(seconds: 1),
          builder: (context, animation, child) {
            return ClipRRect(
              child: Container(
                margin: EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
                padding: EdgeInsets.all(currentPage == 2 ? 3 : 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.5),
                      spreadRadius: currentPage == 2 ? 5 : 4,
                      blurRadius: 7,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: currentPage == 2 ? 10 : 7,
                  backgroundColor: Colors.green.withValues(alpha: 0.7),
                ),
              ),
            );
          },
        ),

      ],
    );
  }
}
