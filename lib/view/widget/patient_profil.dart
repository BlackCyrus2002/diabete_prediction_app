import 'package:flutter/material.dart';

class PatientProfil extends StatelessWidget {
  const PatientProfil({
    super.key,
    required this.nom,
    required this.profession,
    required this.tel,
    required this.date,
    required this.age,
  });

  final String nom;
  final String profession;
  final String tel;
  final String date;
  final int age;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRect(
          child: Container(
            padding: EdgeInsets.all(5),
            margin: EdgeInsets.only(top: 20, bottom: 5, left: 5, right: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(80),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.3),
                  spreadRadius: 1,
                  blurRadius: 4,
                ),
              ],
            ),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 50,
              child: ClipOval(
                child: Image.asset(
                  "assets/patient.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        Text(
          nom.isNotEmpty ? nom : "Nom du patient",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 2),
        Text(
          profession.isNotEmpty ? profession : "Profession du patient",
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 2),
        Text(
          "+225 ${tel.isNotEmpty ? tel : ""}",
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 2),
        Text(
          "Age : ${date.isNotEmpty ? "${age < 0 ? 0 : age} ans" : ""}",
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
