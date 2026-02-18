import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SimpleTogglePage(),
    );
  }
}

class SimpleTogglePage extends StatefulWidget {
  const SimpleTogglePage({super.key});

  @override
  State<SimpleTogglePage> createState() => _SimpleTogglePageState();
}

class _SimpleTogglePageState extends State<SimpleTogglePage> {

  bool _isOn = false;

  void _toggleState() {
    setState(() {
      _isOn = !_isOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cambio de Estado'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              _isOn ? "ENCENDIDO 🔥" : "APAGADO ❄️",
              style: const TextStyle(fontSize: 24),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _toggleState,
              child: const Text("Cambiar estado"),
            )

          ],
        ),
      ),
    );
  }
}
