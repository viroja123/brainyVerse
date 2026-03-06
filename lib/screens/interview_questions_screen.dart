import 'package:flutter/material.dart';

class InterviewQuestionsScreen extends StatelessWidget {
  final String courseTitle;

  const InterviewQuestionsScreen({super.key, required this.courseTitle});

  // Mock data for interview questions
  List<Map<String, String>> getQuestions(String course) {
    switch (course) {
      case 'Java Programming':
        return [
          {
            'question': 'What is the difference between JDK, JRE, and JVM?',
            'answer':
                'JVM (Java Virtual Machine) is an abstract machine that provides the runtime environment in which Java bytecode can be executed. JRE (Java Runtime Environment) is the implementation of JVM and provides physical libraries. JDK (Java Development Kit) contains JRE plus development tools like compiler and debugger.',
          },
          {
            'question': 'What are the main principles of OOP?',
            'answer':
                'The four main principles of OOP are Encapsulation (wrapping data and methods into a single unit), Inheritance (acquiring properties of one class to another), Polymorphism (performing a single action in different ways), and Abstraction (hiding implementation details and showing only functionality).',
          },
          {
            'question':
                'Explain the difference between String and StringBuilder.',
            'answer':
                'String is immutable (cannot be changed once created). StringBuilder is mutable but not thread-safe, making it faster than StringBuffer for appending text.',
          },
          {
            'question': 'What is the difference between Array and ArrayList?',
            'answer':
                'An Array has a fixed size and holds primitives or objects. An ArrayList is dynamic (can grow or shrink) and only holds objects (wrapper classes for primitives).',
          },
        ];
      case 'C Programming':
        return [
          {
            'question': 'What is a pointer in C?',
            'answer':
                'A pointer is a variable that stores the memory address of another variable. It is used for dynamic memory allocation and efficient array/string manipulation.',
          },
          {
            'question': 'What is the difference between malloc() and calloc()?',
            'answer':
                'malloc() allocates a single block of memory and leaves the memory uninitialized (contains garbage values). calloc() allocates multiple blocks of memory and initializes all bytes to zero.',
          },
        ];
      case 'C++ Programming':
        return [
          {
            'question': 'What is the difference between C and C++?',
            'answer':
                'C is a procedural language, while C++ is object-oriented. C does not support function overloading or operator overloading, whereas C++ does. C uses printf/scanf for I/O, C++ uses cout/cin.',
          },
          {
            'question': 'What is a virtual function?',
            'answer':
                'A virtual function is a member function in the base class that you redefine in a derived class. It is declared using the virtual keyword and is used to achieve runtime polymorphism.',
          },
        ];
      case 'Dart':
        return [
          {
            'question': 'What is Dart?',
            'answer':
                'Dart is an open-source, object-oriented, strongly typed, general-purpose programming language developed by Google. It is highly used for creating mobile applications utilizing the Flutter framework.',
          },
          {
            'question': 'What is sound null safety?',
            'answer':
                'Sound null safety ensures that variables cannot contain null unless you explicitly say they can. It helps prevent null reference exceptions, catching these errors at compile time rather than runtime.',
          },
        ];
      default:
        return [
          {
            'question': 'What are the core concepts?',
            'answer':
                'This language involves common programming principles like variables, control flow, functions, and data structures.',
          },
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final questions = getQuestions(courseTitle);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$courseTitle Q&A',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: false,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
                : [const Color(0xFFF3F4F6), const Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          itemCount: questions.length,
          itemBuilder: (context, index) {
            final q = questions[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16.0),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.grey.shade900.withOpacity(0.6)
                    : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Theme(
                data: Theme.of(
                  context,
                ).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 8.0,
                  ),
                  iconColor: const Color(0xFF8E2DE2),
                  collapsedIconColor: isDark
                      ? Colors.grey.shade400
                      : Colors.grey.shade600,
                  childrenPadding: const EdgeInsets.fromLTRB(
                    20.0,
                    0,
                    20.0,
                    20.0,
                  ),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  title: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Q.',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          color: isDark
                              ? Colors.grey.shade500
                              : Colors.grey.shade400,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          q['question'] ?? 'Question',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            height: 1.4,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.black.withOpacity(0.2)
                            : const Color(0xFFF3F4F6).withOpacity(0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: isDark
                            ? Border.all(color: Colors.white.withOpacity(0.05))
                            : Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'A.',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                              color: Color(0xFF8E2DE2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              q['answer'] ?? 'Answer content goes here.',
                              style: TextStyle(
                                fontSize: 16,
                                height: 1.6,
                                color: isDark
                                    ? Colors.grey.shade300
                                    : Colors.grey.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
