import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/Data/questions.dart';
import 'package:quiz_app/summary_list.dart';

class Result extends StatelessWidget {
  const Result(
      {super.key, required this.choosenAnswers, required this.restartQuiz});
  final List<String> choosenAnswers;
  final void Function() restartQuiz;

  List<Map<String, Object>> getSummayData() {
    List<Map<String, Object>> summary = [];

    for (int i = 0; i < choosenAnswers.length; i++) {
      summary.add(
        {
          "question_index": i,
          "question": questions[i].ques,
          "correct_ans": questions[i].answers[0],
          "user_ans": choosenAnswers[i],
        },
      );
    }
    return summary;
  }

  final int correctQuestions = 3;
  @override
  Widget build(BuildContext context) {
    final summaryData = getSummayData();
    final totalQuestions = questions.length;
    final correctAnswers = summaryData.where((data) {
      return data["correct_ans"] == data["user_ans"];
    }).length;

    return Center(
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "You answered $correctAnswers out of $totalQuestions questions correctly!",
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            SummaryList(summaryData: summaryData),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton.icon(
              onPressed: restartQuiz,
              icon: Icon(Icons.refresh),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.deepPurpleAccent,
                foregroundColor: Colors.white,
                iconColor: Colors.white,
              ),
              label: const Text("Restart Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
