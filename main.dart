
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'API GET and POST',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String result = 'Click a button to test API';

  // GET REQUEST
  Future<void> fetchData() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://jsonplaceholder.typicode.com/posts/1',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          result = data.toString();
        });
      } else {
        setState(() {
          result = 'GET request failed';
        });
      }
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    }
  }

  // POST REQUEST
  Future<void> sendData() async {
    try {
      final response = await http.post(
        Uri.parse(
          'https://jsonplaceholder.typicode.com/posts',
        ),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'title': 'My First Post',
          'body': 'Hello Flutter',
          'userId': 1,
        }),
      );

      setState(() {
        result = response.body;
      });
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GET and POST API'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: fetchData,
              child: const Text('GET DATA'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: sendData,
              child: const Text('POST DATA'),
            ),

            const SizedBox(height: 20),

            const Text(
              'API Response:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: SingleChildScrollView(
                child: Text(result),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
