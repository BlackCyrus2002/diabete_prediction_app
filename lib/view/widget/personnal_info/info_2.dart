import 'package:flutter/material.dart';

import '../loading.dart';

class Info2 extends StatefulWidget {
  const Info2({
    super.key,
    required this.formKey2,
    required this.onChanged,
    required this.BMI,
    required this.diabetes_pedigree_function,
    required this.finaly_age,
    required this.loading,
    required this.changeLoading,
    required this.prediction,
    required this.patient,
  });

  final GlobalKey<FormState> formKey2;
  final Function onChanged;
  final TextEditingController BMI;
  final TextEditingController diabetes_pedigree_function;
  final TextEditingController finaly_age;
  final bool loading;
  final VoidCallback changeLoading;
  final Map<String, dynamic> prediction;
  final Map<String, dynamic> patient;

  @override
  State<Info2> createState() => _Info2State();
}

class _Info2State extends State<Info2> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Form(
        key: widget.formKey2,
        child: Column(
          children: [
            Container(
              color: Colors.white,
              child: TextFormField(
                readOnly: widget.loading? true : false,
                controller: widget.BMI,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.onetwothree, color: Colors.black),
                  labelText: "Indice de masse corporelle",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (double.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (double.parse(value) > 67.1) {
                    return "Valeur trop excessive (max = 67.1)";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Colors.white,
              child: TextFormField(
                readOnly: widget.loading? true : false,
                controller: widget.diabetes_pedigree_function,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.show_chart_rounded, color: Colors.black),
                  labelText: "Risque de diabète",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (double.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (double.parse(value) > 2.42) {
                    return "Valeur trop excessive (max = 2.42)";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextFormField(
                readOnly: true,
                controller: widget.finaly_age,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.query_stats, color: Colors.black),
                  labelText: "Age",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 30),
            if (widget.loading == true)
              Loading(
                changeLoading: widget.changeLoading,
                prediction: widget.prediction,
                patient: widget.patient,
              ),
          ],
        ),
      ),
    );
  }
}
