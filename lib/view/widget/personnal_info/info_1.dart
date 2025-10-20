import 'package:flutter/material.dart';

class Info1 extends StatefulWidget {
  const Info1({
    super.key,
    required this.formKey1,
    required this.onChanged,
    required this.pregnancies,
    required this.insulin,
    required this.blood_pressure,
    required this.skin_thickness,
    required this.glucose,
  });

  final GlobalKey<FormState> formKey1;
  final VoidCallback onChanged;
  final TextEditingController pregnancies;
  final TextEditingController insulin;
  final TextEditingController blood_pressure;
  final TextEditingController skin_thickness;
  final TextEditingController glucose;

  @override
  State<Info1> createState() => _Info1State();
}

class _Info1State extends State<Info1> {
  @override
  Widget build(BuildContext context) {
  return Container(
      padding: EdgeInsets.all(10),
      child: Form(
        key: widget.formKey1,
        child: Column(
          children: [
            Container(
              color: Colors.white,
              child: TextFormField(
                controller: widget.pregnancies,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.child_care, color: Colors.black),
                  labelText: "Nombres d'enfants",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (int.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (int.parse(value) > 20) {
                    return "Valeur trop excessive";
                  }

                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Colors.white,
              child: TextFormField(
                controller: widget.glucose,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.show_chart_rounded, color: Colors.black),
                  labelText: "Niveau de glucose dans le sang",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (int.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (int.parse(value) > 199) {
                    return "Valeur trop excessive (max = 199)";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Colors.white,
              child: TextFormField(
                controller: widget.blood_pressure,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.query_stats, color: Colors.black),
                  labelText: "Pression artérielle",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (int.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (int.parse(value) > 122) {
                    return "Valeur trop excessive (max = 122)";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Colors.white,
              child: TextFormField(
                controller: widget.skin_thickness,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.layers_outlined, color: Colors.black),
                  labelText: "Epaisseur de la peau",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (int.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (int.parse(value) > 99) {
                    return "Valeur trop excessive (max = 99)";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Colors.white,
              child: TextFormField(
                controller: widget.insulin,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {});
                  widget.onChanged();
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.show_chart_rounded, color: Colors.black),
                  labelText: "Niveau d'insuline dans le sang",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Veuillez renseigner ce champ";
                  }
                  if (int.parse(value) < 0) {
                    return "Veuillez renseigner un nombre positif";
                  }
                  if (int.parse(value) > 846) {
                    return "Valeur trop excessive (max = 846)";
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
