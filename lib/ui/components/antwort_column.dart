import 'package:flutter/material.dart';
import 'package:meu_anki/ui/components/anki_button.dart';
import 'package:meu_anki/ui/styles/colors.dart';

class AntwortColumn extends StatelessWidget {
  final String satz;
  final String antwort;

  const AntwortColumn({super.key, required this.satz, required this.antwort});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Center(
          child: Text(
            'Satz',
            style: TextStyle(
              color: AppColors.disabled,
              fontSize: 40,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 44),
        Container(
          width: 340,
          height: 139,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              satz,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.disabled,
                fontSize: 34,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        const SizedBox(height: 50),
        Text(
          'Antwort',
          style: TextStyle(
            color: AppColors.surface,
            fontSize: 40,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 44),
        Container(
          width: 340,
          height: 139,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              antwort,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 34,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
