import 'package:alzytonahh_jobs/models/job_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'job_details_screen.dart';

class JobCardScreen extends StatelessWidget {
  final JobModel job;
  const JobCardScreen({required this.job});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Company photo avatar
            if (job.companyPhotoUrl.isNotEmpty)
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(job.companyPhotoUrl),
              ),
            SizedBox(height: 8),

            Text(
              job.title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 4),
            Text(
              job.company,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on, size: 18),
                SizedBox(width: 4),
                Text(job.location),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.work, size: 18),
                SizedBox(width: 4),
                Text(job.jobType),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, size: 18),
                SizedBox(width: 4),
                Text(job.experience),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 18),
                SizedBox(width: 4),
                Text(DateFormat('dd/MM/yy').format(job.postDate)),
                if (job.isNew)
                  Container(
                    margin: EdgeInsets.only(left: 8),
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.yellow,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text("NEW", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            SizedBox(height: 8),
            if (job.requirements != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  'Requires: ${job.requirements}',
                  style: TextStyle(fontSize: 12, color: Colors.blue),
                ),
              ),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => JobDetailsScreen(job: job)),
                  );
                },
                child: Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
