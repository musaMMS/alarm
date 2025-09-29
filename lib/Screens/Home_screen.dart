import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../main.dart';

class HomeScreen extends StatefulWidget {
  final String location;

  const HomeScreen({super.key, required this.location});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();
class Alarm {
  TimeOfDay time;
  DateTime date;
  bool isActive;
  String sound;

  Alarm({required this.time, required this.date, this.isActive = true, required this.sound});
}

class _HomeScreenState extends State<HomeScreen> {
  List<Alarm> alarms = [];

  Future<void> _addAlarm() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2100),
      );

      if (pickedDate != null) {
        // Example: Select ringtone (can be dropdown in UI)
        String selectedSound = await _selectRingtone(); // function returns 'alarm1' or 'alarm2'

        Alarm newAlarm = Alarm(
          time: pickedTime,
          date: pickedDate,
          sound: selectedSound,
        );

        setState(() {
          alarms.add(newAlarm);
        });

        _scheduleAlarm(newAlarm);
      }
    }
  }

// Example ringtone selection function (popup dialog)
  Future<String> _selectRingtone() async {
    String selected = 'alarm1';
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Ringtone'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Ringtone 1'),
                onTap: () {
                  selected = 'alarm1';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Ringtone 2'),
                onTap: () {
                  selected = 'alarm2';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Ringtone 3'),
                onTap: () {
                  selected = 'alarm3';
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
    return selected;
  }


  Future<void> _scheduleAlarm(Alarm alarm) async {
    final int id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    final androidDetails = AndroidNotificationDetails(
      'alarm_channel',
      'Alarms',
      channelDescription: 'Alarm notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound(alarm.sound),
      enableVibration: true,
      ticker: 'ticker',
    );

    final platformDetails = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      'Alarm',
      'Time to wake up!',
      tz.TZDateTime.from(
        DateTime(alarm.date.year, alarm.date.month, alarm.date.day, alarm.time.hour, alarm.time.minute),
        tz.local,
      ),
      platformDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Location
              const Text(
                "Selected Location",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1F4A),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: Colors.white70),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.location,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              /// Alarms Title
              const Text(
                "Alarms",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              /// Alarm List
              Expanded(
                child: alarms.isEmpty
                    ? const Center(
                  child: Text(
                    "No Alarms Added",
                    style: TextStyle(color: Colors.white54),
                  ),
                )
                    : ListView.builder(
                  itemCount: alarms.length,
                  itemBuilder: (context, index) {
                    final alarm = alarms[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1F4A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          /// Time + Date
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                alarm.time.format(context),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${alarm.date.day} ${_monthName(alarm.date.month)} ${alarm.date.year}",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),

                          /// Toggle Switch
                          Switch(
                            value: alarm.isActive,
                            activeColor: Colors.purpleAccent,
                            onChanged: (value) {
                              setState(() {
                                alarm.isActive = value;
                              });
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      /// Floating Action Button (Add Alarm)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        onPressed: _addAlarm,
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return months[month - 1];
  }
}
