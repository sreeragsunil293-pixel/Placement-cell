import 'package:flutter/material.dart';
import 'package:placement_hub/model/user_model.dart';

class StudentDetails extends StatelessWidget {
  final UserModel user;
  const StudentDetails({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(user.name ?? ''),
            Text(user.email ?? ''),
            Text(user.phone ?? ''),
            const Text(
              'Skills',
              style: TextStyle(fontSize: 20),
            ),
            ...List.generate(
              user.skills!.length,
              (index) {
                return Text('${index + 1}${user.skills![index]}');
              },
            )
          ],
        ),
      ),
    );
  }
}
