import 'package:flutter/material.dart';

class Recap extends StatelessWidget {
  const Recap({super.key, required this.patient});

  final Map<String, dynamic> patient;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Resumé du teste",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.start,
            ),
          ],
        ),
        SizedBox(height: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Nombres d'enfants", style: TextStyle(fontSize: 17)),
                    SizedBox(height: 5),
                    Text("Taux de glycémie", style: TextStyle(fontSize: 17)),
                    SizedBox(height: 5),
                    Text("Pression artérielle", style: TextStyle(fontSize: 17)),
                    SizedBox(height: 5),
                    Text(
                      "Epaisseur de la peau",
                      style: TextStyle(fontSize: 17),
                    ),
                    SizedBox(height: 5),
                    Text("Taux d'insuline", style: TextStyle(fontSize: 17)),
                    SizedBox(height: 5),
                    Text("BMI"),
                    SizedBox(height: 5),
                    Text("Risque de diabète", style: TextStyle(fontSize: 17)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      " : ${patient['pregnancies']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['glucose']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['blood_pressure']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['skin_thickness']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['insulin']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['BMI']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      " : ${patient['diabetes_pedigree_function']}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
      ],
    );
  }
}
