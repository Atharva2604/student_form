import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student_profile_data.dart';

class PreviewPage extends StatelessWidget {
  final StudentProfileData profileData;
  const PreviewPage({super.key, required this.profileData});

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  void _submit(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await FirebaseFirestore.instance.collection('students').add({
        'name': profileData.name,
        'surname': profileData.surname,
        'gender': profileData.gender,
        'dob': profileData.dob?.toIso8601String(),
        'year': profileData.year,
        'sem': profileData.sem,
        'skills': profileData.programmingSkills,
        'cgpi': profileData.cgpi,
        'sscPercent': profileData.sscPercent,
        'hscPercent': profileData.hscPercent,
        'sem4Percent': profileData.sem4Percent,
        'sem5Percent': profileData.sem5Percent,
      });

      if (context.mounted) {
        Navigator.pop(context); // close loader
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Success'),
            content: const Text('Profile submitted to Firestore database successfully!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
         Navigator.pop(context);
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error saving to Firebase: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile Preview'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.assignment_ind, size: 80, color: Colors.deepOrange),
                    const SizedBox(height: 16),
                    Text(
                      '${profileData.name} ${profileData.surname}',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),
                    const Divider(height: 32),
                    
                    _buildSectionHeader('Personal Info', context),
                    _buildDataRow('Gender', profileData.gender),
                    _buildDataRow('Date of Birth', profileData.dob != null ? '${profileData.dob!.day}/${profileData.dob!.month}/${profileData.dob!.year}' : 'N/A'),
                    _buildDataRow('Year', profileData.year),
                    _buildDataRow('Semester', profileData.sem),
                    _buildDataRow('Skills', profileData.programmingSkills.isEmpty ? 'None' : profileData.programmingSkills.join(', ')),
                    
                    _buildSectionHeader('Academic Info', context),
                    _buildDataRow('CGPI', profileData.cgpi.toStringAsFixed(2)),
                    _buildDataRow('SSC %', profileData.sscPercent),
                    _buildDataRow('HSC %', profileData.hscPercent),
                    _buildDataRow('SEM IV %', profileData.sem4Percent),
                    _buildDataRow('SEM V %', profileData.sem5Percent),
                    
                    const SizedBox(height: 48),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            foregroundColor: Colors.deepOrange,
                            side: const BorderSide(color: Colors.deepOrange),
                          ),
                          child: const Text('PREV'),
                        ),
                        ElevatedButton(
                          onPressed: () => _submit(context),
                          child: const Text('SUBMIT PROFILE'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
