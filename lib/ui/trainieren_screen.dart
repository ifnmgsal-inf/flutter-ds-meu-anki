import 'package:flutter/material.dart';
import 'package:meu_anki/model/answer.dart';
import 'package:meu_anki/services/answer_service.dart';
import 'package:meu_anki/ui/components/anki_button.dart';
import 'package:meu_anki/ui/components/antwort_column.dart';
import 'package:meu_anki/ui/components/regular_button.dart';
import 'package:meu_anki/ui/components/ubersetzen_column.dart';
import 'package:meu_anki/ui/styles/colors.dart';

class TrainierenScreen extends StatefulWidget {
  const TrainierenScreen({super.key});

  @override
  State<TrainierenScreen> createState() => _TrainierenScreenState();
}

class _TrainierenScreenState extends State<TrainierenScreen> {
  Future<List<Answer>> _answersFuture = AnswerService().getAnswers();
  Answer? _currentAnswer;
  String? _translate;

  Future<void> _loadRandomAnswer() async {
    setState(() {
      _answersFuture = AnswerService().getAnswers();
      _translate = null; // Reset the answer when loading a new question
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Image.asset(
          'images/germany-circle-flag.png',
          width: 40,
          height: 40,
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 30,
            color: AppColors.surface,
          ),
          onPressed: () {
            // Handle home button press
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, size: 30, color: AppColors.surface),
            onPressed: () {
              // Handle logout button press
            },
          ),
        ],
      ),
      backgroundColor: AppColors.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_translate != null)
            Column(
              children: [
                AntwortColumn(
                  satz: _currentAnswer!.sentence,
                  antwort: _translate!,
                ),
                const SizedBox(height: 49),
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Row(
                    children: [
                      AnkiButton(
                        onPressed: () {
                          // Handle "Antwort anzeigen" button press
                          _loadRandomAnswer();
                        },
                        text: 'Leicht',
                        backgroundColor: AppColors.tertiary,
                      ),
                      AnkiButton(
                        onPressed: () {
                          // Handle "Antwort anzeigen" button press
                          _loadRandomAnswer();
                        },
                        text: 'Mittel',
                        backgroundColor: AppColors.warning,
                      ),
                      AnkiButton(
                        onPressed: () {
                          // Handle "Antwort anzeigen" button press
                          _loadRandomAnswer();
                        },
                        text: 'Schwer',
                        backgroundColor: AppColors.error,
                      ),
                    ],
                  ),
                ),
              ],
            )
          else
            FutureBuilder<List<Answer>>(
              future: _answersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: const CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  _currentAnswer = AnswerService.getRandomAnswer(
                    snapshot.data!,
                  );
                  return Column(
                    children: [
                      UbersetzenColumn(satz: _currentAnswer!.sentence),
                      const SizedBox(height: 300),
                      RegularButton(
                        text: 'Antwort anzeigen',
                        onPressed: () {
                          setState(() {
                            if (_currentAnswer != null) {
                              _translate = _currentAnswer!.translation;
                            }
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                } else {
                  return const Text('No data available');
                }
              },
            ),
        ],
      ),
    );
  }
}
