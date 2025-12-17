import 'package:flutter/material.dart';


class TimerCompletedDialog extends StatelessWidget {
  const TimerCompletedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 400,
          minWidth: isMobile ? 0 : 300,
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Title + Close
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Timer Completed",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                "How would you like to proceed?",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // Option 1: Continue from where it stopped
              _buildOptionButton(
                label: "Continue from where it stopped",
                backgroundColor: Colors.white,
                textColor: Colors.black,
                borderColor: Colors.grey.shade300,
                onPressed: () {
                  debugPrint("Continue from where it stopped");
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: 12),

              // Option 2: Give full points (+20)
              _buildOptionButton(
                label: "Give full points (+20)",
                backgroundColor: Colors.green,
                textColor: Colors.white,
                onPressed: () {
                  debugPrint("Give full points (+20)");
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: 12),

              // Option 3: Give half points (+10)
              _buildOptionButton(
                label: "Give half points (+10)",
                backgroundColor: Colors.white,
                textColor: Colors.black,
                borderColor: Colors.green,
                borderWidth: 2,
                onPressed: () {
                  debugPrint("Give half points (+10)");
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: 12),

              // Option 4: Stop without giving points
              _buildOptionButton(
                label: "Stop without giving points",
                backgroundColor: Colors.white,
                textColor: Colors.black,
                borderColor: Colors.grey.shade300,
                onPressed: () {
                  debugPrint("Stop without giving points");
                  Navigator.of(context).pop();
                },
              ),
              const SizedBox(height: 30),

              // Restart Button (Purple)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    debugPrint("Restart timer from beginning");
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    "Restart timer from beginning",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton({
    required String label,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onPressed,
    Color borderColor = Colors.transparent,
    double borderWidth = 1,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: BorderSide(color: borderColor, width: borderWidth),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}