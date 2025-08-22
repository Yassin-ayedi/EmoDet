import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Simple TextField Example',
      home: SimplePage(),
    );
  }
}

class SimplePage extends StatefulWidget {
  const SimplePage({super.key});

  @override
  State<SimplePage> createState() => _SimplePageState();
}

class _SimplePageState extends State<SimplePage> {
  final TextEditingController _controller = TextEditingController();
  final riveUrl = "assets/mood_tracker.riv";
  SMINumber? BS;
  StateMachineController? stateMachineController;
  Artboard? artboard;

  @override
  void initState() {
    super.initState();
    rootBundle.load(riveUrl).then((value) {
      final file = RiveFile.import(value);
      final art = file.mainArtboard;
      stateMachineController = StateMachineController.fromArtboard(
        art,
        "State Machine 1",
      );

      if (stateMachineController != null) {
        art.addController(stateMachineController!);
        for (var element in stateMachineController!.inputs) {
          if (element.name == "Button Selected") {
            BS = element as SMINumber;
          }
        }
      }
      setState(() => artboard = art);
    });
  }

  Future<String?> getEmotion(String text) async {
    final response = await http.post(
      Uri.parse("http://localhost:5000/predict"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"text": text}),
    );

    if (response.statusCode == 200) {
      final emotion = jsonDecode(response.body)["emotion"];
      print("Detected emotion: $emotion");
      return emotion;
    } else {
      print("Error: ${response.body}");
    }
    return null;
  }

  Future<void> _onButtonPressed() async {
    final text = _controller.text;
    final emotion = await getEmotion(text);
    switch (emotion) {
      case "sadness":
        BS?.change(1);
        break;
      case "joy":
        BS?.change(4);
        break;
      case "anger":
        BS?.change(3);
        break;
      case "fear":
        BS?.change(2);
        break;
      case "love":
        BS?.change(5);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Emotion Detector",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "How are you feeling today? 😊",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 1.2,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              if (artboard != null)
                SizedBox(
                  height: 200,
                  child: Rive(artboard: artboard!),
                ),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: 'Enter some text',
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onButtonPressed,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
