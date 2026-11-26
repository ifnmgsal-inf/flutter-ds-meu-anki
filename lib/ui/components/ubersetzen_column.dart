import 'package:flutter/material.dart';
import 'package:meu_anki/model/answer.dart';
import 'package:meu_anki/services/answer_service.dart';
import 'package:meu_anki/ui/components/regular_button.dart';
import 'package:meu_anki/ui/styles/colors.dart';

class UbersetzenColumn extends StatelessWidget {
  final String satz;
  const UbersetzenColumn({super.key, required this.satz});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Center(
          child: Text(
            'Übersetzen',
            style: TextStyle(
              color: AppColors.surface,
              fontSize: 40,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 88),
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
