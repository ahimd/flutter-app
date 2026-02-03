import 'package:flutter/material.dart';
import 'hotel details_screen.dart';
import 'my_appointments_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Map<String, dynamic>> services = [
    {
      'name': 'فندق تاج سباء',
      'location': 'التحرير',
      'rating': 5.0,
      'rooms': ['غرفة مفردة', 'جناح عائلي', 'جناح رئاسي'],
    },
    {
      'name': 'فندق جوهرة تعز',
      'location': 'مفرق ماويه',
      'rating': 4.5,
      'rooms': ['غرفة مزدوجة', 'جناح ملكي', 'غرفة VIP'],
    },
    {
      'name': 'فندق الفخامة',
      'location': 'إب',
      'rating': 4.0,
      'rooms': ['غرفة عادية', 'جناح فاخر'],
    },
    {
      'name': 'فندق فور سيزون',
      'location': 'الحديدة',
      'rating': 4.8,
      'rooms': ['غرفة قياسية', 'جناح خاص'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // 🤍 خلفية فاتحة
      appBar: AppBar(
        backgroundColor: Colors.red, // 🔴 AppBar أحمر
        title: Text('حجز الفنادق'),
        actions: [
          IconButton(
            icon: Icon(Icons.list_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MyAppointmentsScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: services.length,
        itemBuilder: (context, index) {
          final hotel = services[index];
          return Card(
            margin: EdgeInsets.all(12),
            elevation: 4,
            child: ListTile(
              title: Text(
                hotel['name'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${hotel['location']} - ⭐ ${hotel['rating']}'),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // 🔴 زر أحمر
                ),
                child: Text('عرض التفاصيل'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HotelDetailsScreen(hotel: hotel),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
