import 'package:flutter/material.dart';

import '../pages/result_page.dart';

class Loading extends StatefulWidget {
  const Loading({
    super.key,
    required this.changeLoading,
    required this.prediction,
    required this.patient,
  });

  final VoidCallback changeLoading;
  final Map<String, dynamic> prediction;
  final Map<String, dynamic> patient;

  @override
  State<Loading> createState() => _Loading();
}

class _Loading extends State<Loading> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;
  double currentValue = 0.0;
  double targetValue = 0.75;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    animation =
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: controller, curve: Curves.easeInOutCubic),
        )..addListener(() {
          setState(() {});
        });

    controller.forward().whenComplete(() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(
            prediction: widget.prediction,
            patient: widget.patient,
            changeLoading: widget.changeLoading,
          ),
        ),
      );
      widget.changeLoading;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = animation.value;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 120,
          width: 120,
          child: CircularProgressIndicator(
            value: value,
            strokeWidth: 10,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation(
              value < 0.4
                  ? Colors.green.shade400
                  : value < 0.7
                  ? Colors.green.shade500
                  : Colors.green.shade600,
            ),
          ),
        ),
        Text(
          "${(value * 100).toStringAsFixed(0)}%",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: value < 0.4
                ? Colors.green.shade400
                : value < 0.7
                ? Colors.green.shade500
                : Colors.green.shade600,
          ),
        ),
      ],
    );
  }
}
