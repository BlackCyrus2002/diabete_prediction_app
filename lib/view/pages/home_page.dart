import 'package:diabete_prediction/services/API_services.dart';
import 'package:diabete_prediction/view/widget/patient_profil.dart';
import 'package:diabete_prediction/view/widget/personnal_info/info_1.dart';
import 'package:diabete_prediction/view/widget/personnal_info/info_2.dart';
import 'package:diabete_prediction/view/widget/personnal_info/personnal_input.dart';
import 'package:flutter/material.dart';

import '../../model/navigation_page.dart';
import '../widget/navigation.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final formKey = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  late TextEditingController nom;
  late TextEditingController profession;
  late TextEditingController tel;
  late TextEditingController date;
  late TextEditingController lieu;
  late TextEditingController pregnancies;
  late TextEditingController glucose;
  late TextEditingController blood_pressure;
  late TextEditingController skin_thickness;
  late TextEditingController insulin;
  late TextEditingController BMI;
  late TextEditingController diabetes_pedigree_function;
  late TextEditingController final_age;
  int age = 0;
  Map<String, dynamic> prediction = {};
  bool loading = false;
  Map<String, dynamic> patient = {};

  int currentPage = 0;

  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();
    nom = TextEditingController();
    profession = TextEditingController();
    tel = TextEditingController();
    date = TextEditingController();
    lieu = TextEditingController();
    pregnancies = TextEditingController();
    glucose = TextEditingController();
    blood_pressure = TextEditingController();
    skin_thickness = TextEditingController();
    insulin = TextEditingController();
    BMI = TextEditingController();
    diabetes_pedigree_function = TextEditingController();
    final_age = TextEditingController();
  }

  @override
  void dispose() {
    nom.dispose();
    profession.dispose();
    tel.dispose();
    date.dispose();
    lieu.dispose();
    pregnancies.dispose();
    glucose.dispose();
    blood_pressure.dispose();
    skin_thickness.dispose();
    insulin.dispose();
    BMI.dispose();
    diabetes_pedigree_function.dispose();
    final_age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<NavigationPage> pages = [
      NavigationPage(
        widget: PersonnalInput(
          formKey: formKey,
          nom: nom,
          profession: profession,
          tel: tel,
          date: date,
          lieu: lieu,
          age: age,
          calendar: calendar,
          onChanged: () => setState(() {}),
        ),
        state: true,
      ),
      NavigationPage(
        widget: Info1(
          formKey1: formKey1,
          pregnancies: pregnancies,
          glucose: glucose,
          blood_pressure: blood_pressure,
          skin_thickness: skin_thickness,
          insulin: insulin,
          onChanged: () => setState(() {}),
        ),
        state: false,
      ),
      NavigationPage(
        widget: Info2(
          formKey2: formKey2,
          onChanged: () => setState(() {}),
          BMI: BMI,
          diabetes_pedigree_function: diabetes_pedigree_function,
          finaly_age: final_age,
          changeLoading: () => setState(() {
            loading = false;
          }),
          loading: loading,
          prediction: prediction,
          patient: patient,
        ),
        state: false,
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.person, color: Colors.white),
        backgroundColor: Colors.green.withValues(alpha: 0.9),
        title: const Text(
          "Prédiction de diabète",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Navigation(
              currentPage: currentPage,
              state: pages[currentPage].state,
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/image.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(5),
                  child: InkWell(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                    },
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Column(
                            children: [
                              PatientProfil(
                                nom: nom.text,
                                profession: profession.text,
                                tel: tel.text,
                                date: date.text,
                                age: age,
                              ),
                              SizedBox(height: 2),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Divider(),
                              ),
                              pages[currentPage].widget,
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (currentPage > 0)
            FloatingActionButton(
              heroTag: "btn_previous",
              onPressed: () {
                setState(() {
                  currentPage--;
                });
              },
              backgroundColor: Colors.green.withValues(alpha: 0.7),
              child: Icon(Icons.navigate_before, size: 30, color: Colors.white),
            ),
          const SizedBox(width: 10),
          FloatingActionButton(
            heroTag: "btn_next",
            onPressed: () => saveData(pages),
            backgroundColor: Colors.green.withValues(alpha: 0.7),
            child: Icon(
              currentPage == 2
                  ? Icons.check_circle_outline_outlined
                  : Icons.navigate_next,
              size: 30,
              color: Colors.white,
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  calendar() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      helpText: 'Sélectionner une date',
      confirmText: 'Confirmer',
      cancelText: 'Annuler',
      locale: const Locale('fr', 'FR'),
    );
    if (date != null) {
      date.toString();
      this.date.text = "${date.day}/${date.month}/${date.year}";
      setState(() {
        age = now.year - date.year;
      });
    }
  }

  saveData(pages) async {
    if (currentPage == 0) {
      if (formKey.currentState!.validate()) {
        if (currentPage == 0) {
          setState(() {
            if (currentPage < pages.length - 1) {
              currentPage++;
              for (var element in pages) {
                element.state = false;
              }
              pages[currentPage].state = true;
              final_age.text = age.toString();
            }
          });
        }
      }
    }
    if (currentPage == 1) {
      if (formKey1.currentState!.validate()) {
        setState(() {
          if (currentPage < pages.length - 1) {
            currentPage++;
            for (var element in pages) {
              element.state = false;
            }
            pages[currentPage].state = true;
          }
        });
      }
    }
    if (currentPage == 2) {
      if (formKey2.currentState!.validate()) {
        try {
          setState(() {
            loading = true;
            patient = {
              "nom": nom.text,
              "profession": profession.text,
              "tel": tel.text,
              "date": date.text,
              "lieu": lieu.text,
              "pregnancies": pregnancies.text,
              "glucose": glucose.text,
              "blood_pressure": blood_pressure.text,
              "skin_thickness": skin_thickness.text,
              "insulin": insulin.text,
              "BMI": BMI.text,
              "diabetes_pedigree_function": diabetes_pedigree_function.text,
              "age": final_age.text,
            };
          });
          prediction = await ApiServices().callAPI(
            pregnancies.text,
            glucose.text,
            blood_pressure.text,
            skin_thickness.text,
            insulin.text,
            BMI.text,
            diabetes_pedigree_function.text,
            age,
          );
          setState(() {});
          print(loading);
        } catch (e) {
          print(e);
        }
      }
    }
  }
}
