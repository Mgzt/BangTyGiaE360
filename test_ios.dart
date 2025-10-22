import 'package:flutter/material.dart';

void main() {
  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test iOS App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Test iOS App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Null safety test completed!'),
              const Text('ConfigPage fix applied!'),
              ElevatedButton(
                onPressed: () {
                  print('Button pressed - no crash!');
                },
                child: const Text('Test Button'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}