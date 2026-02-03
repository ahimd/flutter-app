import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/appointment.dart';
import '../providers/appointment_provider.dart';

class BookingScreen extends StatefulWidget {
  final String service;
  const BookingScreen({super.key, required this.service});

  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay(hour: 14, minute: 0);

  String? selectedRoomType;

  // ✅ تم تعديل أسماء الفنادق فقط
  final Map<String, List<String>> hotelRooms = {
    'فندق تاج سباء': ['غرفة مفردة', 'جناح عائلي', 'جناح رئاسي'],
    'فندق جوهرة تعز': ['غرفة مزدوجة', 'جناح ملكي', 'غرفة VIP'],
    'فندق الفخامة': ['غرفة عادية', 'جناح فاخر'],
    'فندق  فور سيزون': ['غرفة قياسية', 'جناح خاص'],
  };

  @override
  Widget build(BuildContext context) {
    List<String> rooms = hotelRooms[widget.service] ?? ['غرفة عادية'];

    // تثبيت أول قيمة
    selectedRoomType ??= rooms.first;

    return Scaffold(
      appBar: AppBar(title: Text('حجز ${widget.service}')),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedRoomType,
              decoration: InputDecoration(
                labelText: 'نوع الغرفة',
                border: OutlineInputBorder(),
              ),
              items: rooms.map((room) {
                return DropdownMenuItem(value: room, child: Text(room));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedRoomType = value;
                });
              },
            ),
            SizedBox(height: 20),
            ListTile(
              title: Text(
                'تسجيل الدخول: ${selectedDate.toLocal()}'.split(' ')[0],
              ),
              trailing: Icon(Icons.calendar_today),
              onTap: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );
                if (picked != null) {
                  setState(() => selectedDate = picked);
                }
              },
            ),
            ListTile(
              title: Text('الوقت: ${selectedTime.format(context)}'),
              trailing: Icon(Icons.access_time),
              onTap: () async {
                TimeOfDay? picked = await showTimePicker(
                  context: context,
                  initialTime: selectedTime,
                );
                if (picked != null) {
                  setState(() => selectedTime = picked);
                }
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                final appointment = Appointment(
                  // ✅ الآن يُحفظ نوع الغرفة الصحيح
                  service: '${widget.service} - $selectedRoomType',
                  date: selectedDate.toLocal().toString().split(' ')[0],
                  time: selectedTime.format(context),
                );

                await context.read<AppointmentProvider>().addAppointment(
                  appointment,
                );

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('تم الحجز بنجاح!')));

                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('تأكيد الحجز'),
            ),
          ],
        ),
      ),
    );
  }
}
