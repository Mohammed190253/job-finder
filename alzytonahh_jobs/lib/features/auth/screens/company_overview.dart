import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CompanyOverview extends StatelessWidget {
  final String companyId;

  const CompanyOverview({Key? key, required this.companyId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Company Profile')),
      body: Center(
        child: FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance.collection('companies').doc(companyId).get(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            if (snapshot.hasError) {
              return const Text('Error loading profile');
            }
            if (!snapshot.hasData || !snapshot.data!.exists) {
              return const Text('Company not found');
            }

            final companyData = snapshot.data!.data() as Map<String, dynamic>;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Company Name: ${companyData['companyName']}' ?? 'hii' ),
                Text('Location: ${companyData['location']}'),
                // Display more company information here
              ],
            );
          },
        ),
      ),
    );
  }
}
