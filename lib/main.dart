
import 'package:flutter/material.dart';
import 'package:practices/BiometricService.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const BiometricScreen(),
    );
  }
}

class BiometricScreen extends StatefulWidget {
  const BiometricScreen({super.key});

  @override
  State<BiometricScreen> createState() => _BiometricScreenState();
}

class _BiometricScreenState extends State<BiometricScreen> {
  String status = "Check your biometric availability";
  bool loading = false;

  Future<void> checkBiometric() async {
    try {
      final result = await BiometricService.checkBiometric();

      setState(() {
        status = result;
      });
    } catch (e) {
      setState(() {
        status = e.toString();
      });
    }
  }

  Future<void> authenticate() async {
    setState(() {
      loading = true;
    });

    final success = await BiometricService.authenticate();

    if (!mounted) return;

    setState(() {
      loading = false;
      status = success
          ? "Authentication Successful"
          : "Authentication Failed";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.fingerprint,
                size: 110,
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 25),

              const Text(
                "Biometric Authentication",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                status,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: checkBiometric,
                  child: const Text("Check Biometric"),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : authenticate,
                  child: loading
                      ? const CircularProgressIndicator()
                      : const Text("Authenticate"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
