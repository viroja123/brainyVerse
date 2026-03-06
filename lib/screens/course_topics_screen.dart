import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import 'course_topic_details_screen.dart';

class CourseTopicsScreen extends StatelessWidget {
  final String courseTitle;

  const CourseTopicsScreen({super.key, required this.courseTitle});

  // Mock data for topics
  List<Map<String, String>> getTopics(String course) {
    switch (course) {
      case 'Java Programming':
        return [
          {
            'title': 'Introduction to Java',
            'content':
                'Java is a high-level, class-based, object-oriented programming language that is designed to have as few implementation dependencies as possible. It is widely used for enterprise applications, mobile apps (especially Android), and web systems.',
          },
          {
            'title': 'Variables and Data Types',
            'content':
                'In Java, every variable has a type that determines what kind of values it can hold. The primitive types are boolean, byte, char, short, int, long, float, and double.',
          },
          {
            'title': 'Object-Oriented Programming',
            'content':
                'The core concepts of OOP in Java are Encapsulation, Inheritance, Polymorphism, and Abstraction. These principles define how data and logic are structured into reusable components.',
          },
          {
            'title': 'Control Flow Statements',
            'content':
                'Java provides control flow statements like if, if-else, switch, while, do-while, and for loops to control the execution flow of the program.',
          },
          {
            'title': 'Exception Handling',
            'content':
                'Exception handling in Java is a mechanism to handle runtime errors so that the normal flow of the application can be maintained using try, catch, finally block.',
          },
        ];
      case 'C Programming':
        return [
          {
            'title': 'Introduction to C',
            'content':
                'C is a general-purpose, procedural computer programming language supporting structured programming, lexical variable scope, and recursion, with a static type system.',
          },
          {
            'title': 'Variables and Types',
            'content':
                'C has various data types including char, int, float, and double. Variables must be declared before they are used.',
          },
          {
            'title': 'Operators and Expressions',
            'content':
                'C provides a wide range of operators such as arithmetic, relational, logical, and bitwise operators for low degree data manipulation.',
          },
          {
            'title': 'Pointers',
            'content':
                'A pointer is a variable whose value is the address of another variable. They are a powerful feature of C that allow direct memory access.',
          },
          {
            'title': 'Arrays and Strings',
            'content':
                'An array is a collection of similar data elements stored at contiguous memory locations. A string is simply an array of characters.',
          },
        ];
      case 'C++ Programming':
        return [
          {
            'title': 'Introduction to C++',
            'content':
                'C++ is a cross-platform language that can be used to create high-performance applications. It was developed as an extension to the C language.',
          },
          {
            'title': 'Classes and Objects',
            'content':
                'The fundamental building blocks of C++ object-oriented programming. A class is a blueprint, and an object is an instance.',
          },
          {
            'title': 'Constructors & Destructors',
            'content':
                'Constructors are special member functions called when an object is created. Destructors are called when an object goes out of scope and is destroyed.',
          },
          {
            'title': 'Inheritance',
            'content':
                'Inheritance allows one class to inherit the properties and characteristics of another class, promoting code reusability.',
          },
          {
            'title': 'Polymorphism',
            'content':
                'Polymorphism in C++ means "many forms", allowing functions to process objects differently based on their data type or class.',
          },
        ];
      case 'Dart':
        return [
          {
            'title': 'Introduction to Dart',
            'content':
                'Dart is a client-optimized language for fast apps on any platform. It is developed by Google and is the backbone for the Flutter framework.',
          },
          {
            'title': 'Variables and Types',
            'content':
                'Dart provides sound null safety. Standard data types include num, String, bool, List, and Map.',
          },
          {
            'title': 'Functions',
            'content':
                'Dart is a true object-oriented language, so even functions are objects and have a type, Function. They can be assigned to variables.',
          },
          {
            'title': 'Classes',
            'content':
                'Dart is an object-oriented language with classes and mixin-based inheritance. Every object is an instance of a class.',
          },
          {
            'title': 'Asynchronous Programming',
            'content':
                'Dart has excellent built-in support for asynchronous programming using Futures, Streams, async, and await.',
          },
        ];
      default:
        return [
          {
            'title': 'Introduction',
            'content': 'General introduction to the topic.',
          },
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final topics = getTopics(courseTitle);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          courseTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: false,
      body: Container(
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
          itemCount: topics.length,
          itemBuilder: (context, index) {
            final topic = topics[index];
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
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    ProgressService.addStudyTime(0.1);
                    ProgressService.updateCourseProgress(
                      courseTitle,
                      1.0 / topics.length,
                    );
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CourseTopicDetailsScreen(
                          courseTitle: courseTitle,
                          topicTitle: topic['title'] ?? 'Title',
                          topicContent: topic['content'] ?? 'Content',
                          chapterNumber: index + 1,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        // Chapter number indicator
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF8E2DE2).withOpacity(0.2)
                                : const Color(0xFF8E2DE2).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8E2DE2),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Chapter ${index + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark
                                      ? Colors.grey.shade400
                                      : Colors.grey.shade500,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                topic['title'] ?? 'Title',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: isDark
                              ? Colors.grey.shade600
                              : Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
