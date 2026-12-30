import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';

void main() => runApp(const MaterialApp(home: AndroidIdScreen()));

class AndroidIdScreen extends StatelessWidget {
  const AndroidIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceInfo = DeviceInfoPlugin();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Android Device Info'),
      ),
      body: FutureBuilder<AndroidDeviceInfo>(
        future: deviceInfo.androidInfo,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No Android info found'));
          }

          final info = snapshot.data!;
          final data = info.data; // All available info map

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // Highlight Android ID & Model at the top
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Android ID: ${info.id}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Model: ${info.model} (${info.manufacturer})',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Android Version: ${info.version.release} (SDK ${info.version.sdkInt})',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'All Device Details:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...data.entries.map((entry) => ListTile(
                    title: Text(
                      entry.key,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${entry.value}'),
                    dense: true,
                  )),
            ],
          );
        },
      ),
    );
  }
}
