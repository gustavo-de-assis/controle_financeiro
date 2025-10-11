import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class Clock extends StatefulWidget {
  const Clock({super.key});

  @override
  State<Clock> createState() => _ClockState();
}

class _ClockState extends State<Clock> {
  TimeOfDay _time = TimeOfDay.now();
  String _todayDate = "";
  @override
  void initState() {
    super.initState();
    _initializeDateFormatting();
    _updateTime();
    _currentDate();
  }

  Future<void> _initializeDateFormatting() async {
    await initializeDateFormatting('pt_BR', null);
  }

  void _updateTime() {
    setState(() {
      _time = TimeOfDay.now();
      _currentDate();
    });
    Future.delayed(const Duration(seconds: 1), _updateTime);
  }

  void _currentDate() {
    DateTime now = DateTime.now();
    _todayDate = DateFormat('EEEE,d \'de\' MMMM \'de\' y', 'pt_BR').format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          _time.format(context),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          _todayDate,
          style: const TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ],
    );
  }
}
