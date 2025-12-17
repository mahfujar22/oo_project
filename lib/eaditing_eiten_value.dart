import 'package:flutter/material.dart';

class EditEitanValuesScreen extends StatefulWidget {
  const EditEitanValuesScreen({super.key});

  @override
  State<EditEitanValuesScreen> createState() => _EditEitanValuesScreenState();
}

class _EditEitanValuesScreenState extends State<EditEitanValuesScreen> {
  final List<Map<String, dynamic>> values = [
    {"icon": Icons.sentiment_satisfied, "color": Colors.deepOrange, "title": "Derech Erets", "value": 10},
    {"icon": Icons.eco, "color": Colors.green, "title": "Responsibility", "value": 10},
    {"icon": Icons.star_border, "color": Colors.blue, "title": "Integrity", "value": 10},
    {"icon": Icons.trending_up, "color": Colors.amber, "title": "Improvement", "value": 10},
    {"icon": Icons.favorite_border, "color": Colors.orange, "title": "Kindness", "value": 10},
    {"icon": Icons.volunteer_activism, "color": Colors.purple, "title": "Respect", "value": 10},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Definitions of Eitan values',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.close),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Customize this classroom Eitan’s values according to your needs.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ...List.generate(values.length, (index) {
                final item = values[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: item['color'],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(item['icon'], color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          initialValue: item['title'],
                          decoration: const InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Container(
                        width: 48,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            item['value'].toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {},
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
