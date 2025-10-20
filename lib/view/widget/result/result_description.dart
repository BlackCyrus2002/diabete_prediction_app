import 'package:diabete_prediction/view/widget/result/chart.dart';
import 'package:flutter/material.dart';

class ResultDescription extends StatelessWidget {
  const ResultDescription({super.key, required this.prediction});

  final Map<String, dynamic> prediction;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (prediction.isNotEmpty)
          Column(
            children: [
              Chart(prediction: prediction),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (prediction['resultats'] == 0)
                      Text(
                        "D'après le test effectué, vous n'êtes pas atteint du diabète! "
                        "${prediction['probabilities']['diabetes'] < 65 ? "Cependant "
                                  "vous devez désormais faire attention à votre santé et controler votre alimentation." : ""} ",
                        style: TextStyle(fontSize: 17),
                      ),
                    if (prediction['resultats'] == 1)
                      Text(
                        "D'après le test effectué, vous êtes atteint du diabète! "
                        "${prediction['probabilities']['diabetes'] < 65 ? "Vous devez désormais controler votre alimentation et vous rendre chez votre medecin"
                                  "pour vous prodiguer un traitement approprié." : ""} ",
                        style: TextStyle(fontSize: 17),
                      ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}
