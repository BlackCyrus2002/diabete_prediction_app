import 'package:flutter/material.dart';

class ErrorButton extends StatelessWidget {
  const ErrorButton({super.key, required this.prediction,required this.changeLoading});
  final Map<String, dynamic> prediction;
  final VoidCallback changeLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (prediction.isEmpty)
          Column(
            children: [
              Text(
                "Aïee, erreur lors de l'analyse des données\nVeuillez réessayer",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  changeLoading();
                  Navigator.pop(context);
                },
                child: Text('Réessayer'),
              ),
            ],
          ),
      ],
    );
  }
}
