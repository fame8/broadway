class QuizModel {
  final String question;
  final String answer;
  QuizModel({required this.question, required this.answer});
}

class QuizService {
  int questionNumber = 0;
  List<QuizModel> nepalQuiz = [
    QuizModel(
      question: "What is the capital city of Nepal?",
      answer: "Kathmandu",
    ),
    QuizModel(
      question: "Which mountain in Nepal is the highest peak in the world?",
      answer: "Mount Everest",
    ),
    QuizModel(question: "What is the national animal of Nepal?", answer: "Cow"),
    QuizModel(
      question: "In which year did Nepal become a federal democratic republic?",
      answer: "2008",
    ),
    QuizModel(
      question:
          "Which UNESCO World Heritage site is located in Kathmandu Valley?",
      answer: "Pashupatinath Temple",
    ),
    QuizModel(
      question: "What is the official language of Nepal?",
      answer: "Nepali",
    ),
    QuizModel(
      question:
          "Which famous temple is known as the temple of Lord Shiva in Kathmandu?",
      answer: "Pashupatinath Temple",
    ),
    QuizModel(
      question: "What currency is used in Nepal?",
      answer: "Nepalese Rupee",
    ),
    QuizModel(
      question:
          "Which national park in Nepal is famous for one-horned rhinoceroses?",
      answer: "Chitwan National Park",
    ),
    QuizModel(
      question: "What are the three main geographical regions of Nepal?",
      answer: "Mountain, Hill, and Terai",
    ),
  ];
}
