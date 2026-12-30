/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 30/12/2026 8:28 AM
 ==================================================================
*/

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo ID App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DemoIdHome(),
    );
  }
}

class DemoIdHome extends StatefulWidget {
  const DemoIdHome({super.key});

  @override
  State<DemoIdHome> createState() => _DemoIdHomeState();
}

class _DemoIdHomeState extends State<DemoIdHome> {
  final _storage = const FlutterSecureStorage();
  static const String _keyAfAg = 'af_ag';
  
  String? _savedValue;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedValue();
  }

  Future<void> _loadSavedValue() async {
    try {
      final value = await _storage.read(key: _keyAfAg);
      setState(() {
        _savedValue = value;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _writeSecretNumber() async {
    // Write once check: if already exists, don't overwrite
    final existing = await _storage.read(key: _keyAfAg);
    if (existing != null && existing.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Secret number "af_ag" is already written!')),
        );
      }
      return;
    }

    // Write the secret number called "af_ag"
    const secretValue = 'af_ag';
    await _storage.write(key: _keyAfAg, value: secretValue);
    
    await _loadSavedValue();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Secret number "af_ag" written successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo ID - Secret Number'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: _isLoading
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Stored Secret Number ("af_ag"):',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _savedValue != null && _savedValue!.isNotEmpty
                          ? _savedValue!
                          : 'No secret number saved yet.',
                      style: TextStyle(
                        fontSize: 22,
                        color: _savedValue != null && _savedValue!.isNotEmpty
                            ? Colors.green
                            : Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: (_savedValue != null && _savedValue!.isNotEmpty)
                          ? null // Disable button once written so it writes only once
                          : _writeSecretNumber,
                      icon: const Icon(Icons.save),
                      label: const Text('Write Secret Number Once ("af_ag")'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
