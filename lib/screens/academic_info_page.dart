import 'package:flutter/material.dart';
import '../models/student_profile_data.dart';
import 'preview_page.dart';

class AcademicInfoPage extends StatefulWidget {
  final StudentProfileData profileData;
  const AcademicInfoPage({super.key, required this.profileData});

  @override
  State<AcademicInfoPage> createState() => _AcademicInfoPageState();
}

class _AcademicInfoPageState extends State<AcademicInfoPage> {
  final _formKey = GlobalKey<FormState>();
  
  double _cgpi = 0.0;
  late TextEditingController _sscController;
  late TextEditingController _hscController;
  late TextEditingController _sem4Controller;
  late TextEditingController _sem5Controller;
  bool _consent = false;

  @override
  void initState() {
    super.initState();
    _cgpi = widget.profileData.cgpi;
    _sscController = TextEditingController(text: widget.profileData.sscPercent);
    _hscController = TextEditingController(text: widget.profileData.hscPercent);
    _sem4Controller = TextEditingController(text: widget.profileData.sem4Percent);
    _sem5Controller = TextEditingController(text: widget.profileData.sem5Percent);
  }

  void _clear() {
    setState(() {
      _cgpi = 0.0;
      _sscController.clear();
      _hscController.clear();
      _sem4Controller.clear();
      _sem5Controller.clear();
      _consent = false;
    });
  }

  void _next() {
    if (_formKey.currentState!.validate()) {
      if (!_consent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please accept the consent note')),
        );
        return;
      }

      widget.profileData.cgpi = _cgpi;
      widget.profileData.sscPercent = _sscController.text;
      widget.profileData.hscPercent = _hscController.text;
      widget.profileData.sem4Percent = _sem4Controller.text;
      widget.profileData.sem5Percent = _sem5Controller.text;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PreviewPage(profileData: widget.profileData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Academic Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('CGPI: ${_cgpi.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 16),
                  Slider(
                    value: _cgpi,
                    min: 0,
                    max: 10,
                    divisions: 100,
                    label: _cgpi.toStringAsFixed(2),
                    onChanged: (v) => setState(() => _cgpi = v),
                    activeColor: Colors.deepOrange,
                  ),
                  const SizedBox(height: 32),
                  Text('Percentages (%)', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _sscController,
                          decoration: const InputDecoration(labelText: 'SSC %'),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _hscController,
                          decoration: const InputDecoration(labelText: 'HSC %'),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _sem4Controller,
                          decoration: const InputDecoration(labelText: 'SEM IV %'),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _sem5Controller,
                          decoration: const InputDecoration(labelText: 'SEM V %'),
                          keyboardType: TextInputType.number,
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Card(
                    color: Colors.grey.shade100,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.grey.shade300)
                    ),
                    child: CheckboxListTile(
                      title: const Text('I clarify that the information provided is true and accurate to the best of my knowledge.'),
                      value: _consent,
                      onChanged: (v) => setState(() => _consent = v!),
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: Colors.deepOrange,
                    ),
                  ),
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
                      OutlinedButton(
                        onPressed: _clear,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          foregroundColor: Colors.deepOrange,
                          side: const BorderSide(color: Colors.deepOrange),
                        ),
                        child: const Text('CLEAR'),
                      ),
                      ElevatedButton(
                        onPressed: _next,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        ),
                        child: const Text('NEXT'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
