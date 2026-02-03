import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/appointment_provider.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ التعديل الوحيد: تحميل الحجوزات بعد بناء الشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AppointmentProvider>().loadAppointments();
    });

    return Scaffold(
      appBar: AppBar(title: Text('الحجوزات')),
      body: Consumer<AppointmentProvider>(
        builder: (context, provider, child) {
          return provider.appointments.isEmpty
              ? Center(child: Text('لا توجد حجوزات حتى الآن'))
              : ListView.builder(
                  itemCount: provider.appointments.length,
                  itemBuilder: (context, index) {
                    final appt = provider.appointments[index];
                    return Card(
                      margin: EdgeInsets.all(12),
                      child: ListTile(
                        title: Text(appt.service),
                        subtitle: Text(
                          'التاريخ: ${appt.date}\nالوقت: ${appt.time}',
                        ),
                        isThreeLine: true,
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
