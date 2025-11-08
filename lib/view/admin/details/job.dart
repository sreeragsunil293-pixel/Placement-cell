import 'package:flutter/material.dart';
import 'package:placement_hub/model/job_model.dart';

class JobDetailsAdmin extends StatelessWidget {
  final JobModel job;
  const JobDetailsAdmin({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Job Details',
              style: TextStyle(fontSize: 20),
            ),
            Text(job.title ?? ''),
            Text(job.category ?? ''),
            Text(job.description ?? ''),
            Text(job.jobType ?? ''),
            Text(job.location ?? ''),
            Text(job.salary ?? ''),
            Text('Job Posted By ${job.recruiter?.company}'),
            Text(job.postDate ?? ''),
          ],
        ),
      ),
    );
  }
}
