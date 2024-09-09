import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  final String? name;
  final String? location;
  final String? startDate;
  final String? startTime;
  final String? endTime;
  final String? organiser;
  const ActivityCard(
      {super.key,
      this.name,
      this.location,
      this.startDate,
      this.startTime,
      this.endTime,
      this.organiser});
  @override
  Widget build(BuildContext context) {
    return Card();
  }
}
