import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF0f3460),
        scaffoldBackgroundColor: const Color(0xFF1a1a2e),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF16213e),
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  // Handles the "Ignite" button logic and triggers liftoff.
  void _incrementCounter() {
    setState(() {
      if (_counter < 100) {
        _counter++;
      }
      if (_counter == 100) {
        _showLaunchSuccessDialog();
      }
    });
  }

  // Handles the "Decrement" button logic.
  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  // Handles the "Reset" button logic.
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  // Provides visual feedback by changing the counter's color.
  Color _getTextColor() {
    if (_counter == 0) return Colors.red.shade400;
    if (_counter > 50) return Colors.green.shade400;
    return Colors.orange.shade400;
  }

  // Bonus Mission: Shows a success dialog upon reaching 100.
  void _showLaunchSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF16213e),
          title: const Row(
            children: [
              Icon(Icons.rocket_launch, color: Colors.blueAccent),
              SizedBox(width: 10),
              Text('Mission Success!'),
            ],
          ),
          content: const Text('Congratulations, Cadet! The rocket has successfully launched into orbit.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Awesome!'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚀 Rocket Launch Controller'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Displays "LIFTOFF!" or the counter value.
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Text(
                _counter == 100 ? 'LIFTOFF!' : '$_counter',
                key: ValueKey<int>(_counter),
                style: TextStyle(
                  fontSize: 80.0,
                  fontWeight: FontWeight.bold,
                  color: _counter == 100 ? Colors.green : _getTextColor(),
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
              child: Slider(
                min: 0,
                max: 100,
                value: _counter.toDouble(),
                onChanged: (double value) {
                  setState(() => _counter = value.toInt());
                },
                activeColor: Colors.blueAccent,
                inactiveColor: const Color(0xFFe94560),
              ),
            ),

            // All control buttons in a single row.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _decrementCounter,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  child: const Text('Decrement'),
                ),
                ElevatedButton(
                  onPressed: _incrementCounter,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Ignite'),
                ),
                ElevatedButton(
                  onPressed: _resetCounter,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}