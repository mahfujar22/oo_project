import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';


class NoiseMeterScreen extends StatefulWidget {
  const NoiseMeterScreen({super.key});

  @override
  State<NoiseMeterScreen> createState() => _NoiseMeterScreenState();
}

class _NoiseMeterScreenState extends State<NoiseMeterScreen> {
  Duration timerDuration = const Duration(minutes: 5);
  Timer? _timer;
  bool isRunning = false;
  double currentNoiseLevel = 45; // Example current dB

  final List<Map<String, dynamic>> history = [
    {"time": "10:15 am", "status": "Good", "color": Colors.green},
    {"time": "10:10 am", "status": "Satisfactory", "color": Colors.lightGreen},
    {"time": "10:05 am", "status": "Fair", "color": Colors.orange},
    {"time": "10:00 am", "status": "Poor", "color": Colors.red},
  ];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    setState(() => isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (timerDuration.inSeconds > 0) {
          timerDuration = Duration(seconds: timerDuration.inSeconds - 1);
        } else {
          stopTimer();
        }
      });
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    setState(() => isRunning = false);
  }

  void stopTimer() {
    _timer?.cancel();
    setState(() {
      isRunning = false;
      timerDuration = const Duration(minutes: 5);
    });
  }

  void resetTimer() {
    stopTimer();
    setState(() => timerDuration = const Duration(minutes: 5));
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes);
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "History - Grade 5",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                isRunning ? "Stop" : "Start",
                style: TextStyle(
                  color: isRunning ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Noise Level Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Permitted Noise Level", style: TextStyle(fontSize: 16)),
                        Text("50 dB", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Current Noise Level", style: TextStyle(fontSize: 16)),
                        Text(
                          "${currentNoiseLevel.toInt()} dB",
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Noise Gauge
              Center(
                child: CustomPaint(
                  size: const Size(300, 180),
                  painter: NoiseGaugePainter(currentNoiseLevel: currentNoiseLevel),
                ),
              ),
              const SizedBox(height: 20),

              // Timer
              Center(
                child: Text(
                  formatTime(timerDuration),
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.blue),
                ),
              ),
              const SizedBox(height: 20),

              // Control Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: isRunning ? pauseTimer : startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: Text(isRunning ? "Pause" : "Start", style: const TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: stopTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text("Stop", style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // History Title
              const Text(
                "History",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // History List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final item = history[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: item["color"],
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(item["time"], style: const TextStyle(fontSize: 16)),
                        const Spacer(),
                        Text(
                          item["status"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: item["color"],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom Painter for Noise Gauge
class NoiseGaugePainter extends CustomPainter {
  final double currentNoiseLevel;

  NoiseGaugePainter({required this.currentNoiseLevel});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;

    // Background arc
    final bgPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 20
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14, // start from left
      3.14, // 180 degrees
      false,
      bgPaint,
    );

    // Color segments
    final colors = [Colors.green, Colors.lightGreen, Colors.orange, Colors.red];
    final segmentAngle = 3.14 / 4;

    for (int i = 0; i < 4; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..strokeWidth = 20
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        3.14 + (i * segmentAngle),
        segmentAngle,
        false,
        paint,
      );
    }

    // Needle
    final progress = (currentNoiseLevel / 100).clamp(0.0, 1.0);
    final needleAngle = 3.14 + (progress * 3.14);

    final needlePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      center,
      Offset(
        center.dx + radius * 0.8 * cos(needleAngle),
        center.dy + radius * 0.8 * sin(needleAngle),
      ),
      needlePaint,
    );

    // Center circle
    canvas.drawCircle(center, 12, Paint()..color = Colors.black);
    canvas.drawCircle(center, 8, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}