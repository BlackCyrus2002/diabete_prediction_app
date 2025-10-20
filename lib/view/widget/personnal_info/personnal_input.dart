import 'package:flutter/material.dart';

class PersonnalInput extends StatefulWidget {
  const PersonnalInput({
    super.key,
    required this.formKey,
    required this.nom,
    required this.profession,
    required this.tel,
    required this.date,
    required this.lieu,
    required this.age,
    required this.calendar,
    required this.onChanged,
  });

  final TextEditingController nom;
  final TextEditingController profession;
  final TextEditingController tel;
  final TextEditingController date;
  final TextEditingController lieu;
  final GlobalKey<FormState> formKey;
  final int age;
  final Function calendar;
  final VoidCallback onChanged;

  @override
  State<PersonnalInput> createState() => _PersonnalInputState();
}

class _PersonnalInputState extends State<PersonnalInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 2),
        Text(
          "Renseignez les informations suivantes svp :",
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Form(
            key: widget.formKey,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: TextFormField(
                    controller: widget.nom,
                    onChanged: (value) {
                      setState(() {});
                      widget.onChanged();
                    },
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person, color: Colors.black),
                      labelText: "Nom du patient",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Veuillez renseigner ce champ";
                      }
                      if (value.length < 4) {
                        return "Le champs doit contenir au moins 3 caractères";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  color: Colors.white,
                  child: TextFormField(
                    controller: widget.profession,
                    keyboardType: TextInputType.name,
                    onChanged: (value) {
                      setState(() {});
                      widget.onChanged();
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.work, color: Colors.black),
                      labelText: "Profession du patient",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Veuillez renseigner ce champ";
                      }
                      if (value.length < 4) {
                        return "Le champs doit contenir au moins 3 caractères";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  color: Colors.white,
                  child: TextFormField(
                    controller: widget.date,
                    keyboardType: TextInputType.datetime,
                    onTap: () => widget.calendar(),
                    readOnly: true,
                    decoration: InputDecoration(
                      prefixIcon: IconButton(
                        onPressed: () => widget.calendar(),
                        icon: const Icon(Icons.date_range, color: Colors.black),
                      ),
                      labelText: "Date de naissance",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Veuillez renseigner ce champ";
                      }
                      if (widget.age <= 0) {
                        return "Veuillez renseigner une date de naissance valide";
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 10),
                Container(
                  color: Colors.white,
                  child: TextFormField(
                    controller: widget.lieu,
                    keyboardType: TextInputType.name,
                    onChanged: (value) {
                      setState(() {});
                      widget.onChanged();
                    },
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_on, color: Colors.black),
                      labelText: "Lieu d'habitation",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Veuillez renseigner ce champ";
                      }
                      if (value.length < 3) {
                        return "Le champs doit contenir au moins 2 caractères";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  color: Colors.white,
                  child: TextFormField(
                    onChanged: (value) {
                      setState(() {});
                      widget.onChanged();
                    },
                    controller: widget.tel,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: InputDecoration(
                      prefixIcon: Container(
                        width: 20,
                        margin: EdgeInsets.only(left: 5),
                        child: Center(
                          child: Text("+225", style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      labelText: "Numéro de téléphone",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Veuillez renseigner ce champ";
                      }
                      if (value.length != 10) {
                        return "Le champs doit contenir 10 chiffres";
                      }
                      if (value[0] != 0.toString()) {
                        return "Le numéro de téléphone doit commencer par 0";
                      }
                      if (value[1] != 1.toString() &&
                          value[1] != 5.toString() &&
                          value[1] != 7.toString()) {
                        return "Le format du numéro n'est pas valide";
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
