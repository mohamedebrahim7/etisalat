/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 11:15 AM
 ==================================================================
*/
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: HomeScreen()));

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CrashDemoScreen()),
            );
          },
          child: const Text('Open Second Screen'),
        ),
      ),
    );
  }
}

class CrashDemoScreen extends StatefulWidget {
  const CrashDemoScreen({super.key});

  @override
  State<CrashDemoScreen> createState() => _CrashDemoScreenState();
}

class _CrashDemoScreenState extends State<CrashDemoScreen> {
  String status = 'Loading data...';

  @override
  void initState() {
    super.initState();
    print("🟢 CrashDemoScreen INITIALIZED");
    _fetchData();
  }


  @override
  void dispose() {
    print("🔴 CrashDemoScreen DISPOSED");
    super.dispose();
  }

  Future<void> _fetchData() async {
    // Simulates a 3-second network request
    await Future.delayed(const Duration(seconds: 3));

    // ❌ CRASH: If you pressed Back before 3 seconds passed,
    // this widget is already disposed, causing:
    // "Unhandled Exception: setState() called after dispose()"

    //✅ FIX: Uncomment the line below to prevent the crash:
    if (!mounted) return;
    setState(() {
      status = 'Data loaded!';
    });


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(child: Text(status)),
    );
  }
}
