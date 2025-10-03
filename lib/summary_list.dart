import 'package:flutter/material.dart';

class SummaryList extends StatelessWidget {
  const SummaryList({super.key, required this.summaryData});
  final List<Map<String, Object>> summaryData;

  @override
  Widget build(context) {
    return SizedBox(
      height: 500,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (data["correct_ans"] == data["user_ans"])
                    numberedCircle((data["question_index"] as int) + 1,
                        const Color.fromARGB(255, 97, 151, 246))
                  else
                    numberedCircle((data["question_index"] as int) + 1,
                        const Color.fromARGB(255, 254, 117, 215)),
                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data["question"] as String,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          "Correct answer : ${data["correct_ans"] as String}",
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 203, 220, 250)
                          ),
                        ),
                        Text(
                          "Your answer : ${data["user_ans"] as String}",
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 203, 220, 250)
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

Widget numberedCircle(int number, Color backgroundColor) {
  return CircleAvatar(
    radius: 16,
    backgroundColor: backgroundColor,
    child: Text(
      number.toString(),
      style: const TextStyle(
        color: Colors.black,
      ),
    ),
  );
}
