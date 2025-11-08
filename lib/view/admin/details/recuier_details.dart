import 'package:flutter/material.dart';
import 'package:placement_hub/model/recruiter_model.dart';

class RecuierDetails extends StatelessWidget {
  final RecruiterModel recruiter;
  const RecuierDetails({super.key, required this.recruiter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(recruiter.company ?? ''),
            Text(recruiter.email ?? ''),
            Text(recruiter.number ?? ''),
          ],
        ),
      ),
    );
  }
}
