import 'package:diabete_prediction/view/widget/result/button_navigation.dart';
import 'package:diabete_prediction/view/widget/result/error_button.dart';
import 'package:diabete_prediction/view/widget/result/head.dart';
import 'package:diabete_prediction/view/widget/result/recap.dart';
import 'package:diabete_prediction/view/widget/result/result_description.dart';
import 'package:diabete_prediction/view/widget/result/test_result.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({
    super.key,
    required this.prediction,
    required this.patient,
    required this.changeLoading,
  });

  final Map<String, dynamic> prediction;
  final Map<String, dynamic> patient;
  final VoidCallback changeLoading;

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.person),
        title: const Text("Résultats du teste"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20),
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Head(patient: widget.patient),
                  SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(),
                  ),
                  SizedBox(height: 10),
                  Recap(patient: widget.patient),
                  SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(),
                  ),
                  SizedBox(height: 10),
                  TestResult(prediction: widget.prediction),
                  ResultDescription(prediction: widget.prediction),
                  ErrorButton(
                    prediction: widget.prediction,
                    changeLoading: widget.changeLoading,
                  ),
                  SizedBox(height: 10),
                  ButtonNavigation(
                    prediction: widget.prediction,
                    patient: widget.patient,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
