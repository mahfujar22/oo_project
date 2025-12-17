import 'dart:async';
import 'package:flutter/material.dart';
class OngoingTimerScreen extends StatefulWidget {
  const OngoingTimerScreen({super.key});

  @override
  State<OngoingTimerScreen> createState() => _OngoingTimerScreenState();
}

class _OngoingTimerScreenState extends State<OngoingTimerScreen> {
  Duration duration = const Duration(minutes: 3); // Initial 3 minutes
  Timer? _timer;
  bool isRunning = true;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (duration.inSeconds > 0) {
          duration = Duration(seconds: duration.inSeconds - 1);
        } else {
          _timer?.cancel();
          isRunning = false;
          // Timer finished logic (optional)
        }
      });
    });
  }

  void togglePause() {
    setState(() {
      if (isRunning) {
        _timer?.cancel();
      } else {
        startTimer();
      }
      isRunning = !isRunning;
    });
  }

  void addMinute(int minutes) {
    setState(() {
      duration = Duration(seconds: duration.inSeconds + minutes * 60);
    });
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final double circleSize = MediaQuery.of(context).size.width * 0.7;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Close button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.close, size: 30),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(height: 20),

              // Title & Description
              const Text(
                "Quiet Entry to Lesson",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Students quietly prepare for the lesson. Stay calm and get ready to begin.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Circular Timer
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: circleSize,
                    height: circleSize,
                    child: CircularProgressIndicator(
                      value: duration.inSeconds / 180, // assuming initial 3 min = 180s
                      strokeWidth: 12,
                      backgroundColor: Colors.pink.shade50,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade400),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        formatDuration(duration),
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: togglePause,
                        child: Text(
                          isRunning ? "Pause" : "Resume",
                          style: const TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Reward
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "Reward: +20 points",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // +1 and -1 minute buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => addMinute(1),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: const Text("+ 1 minute", style: TextStyle(fontSize: 16)),
                  ),
                  ElevatedButton(
                    onPressed: duration.inMinutes > 0 ? () => addMinute(-1) : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: const Text("- 1 minute", style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
              const SizedBox(height: 50),

              // Stop Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _timer?.cancel();
                  //  Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.alarm, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        "Stop",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}