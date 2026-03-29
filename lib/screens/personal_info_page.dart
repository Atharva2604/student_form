import 'package:flutter/material.dart';
import '../models/student_profile_data.dart';
import 'academic_info_page.dart';

class PersonalInfoPage extends StatefulWidget {
  final StudentProfileData profileData;
  const PersonalInfoPage({super.key, required this.profileData});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _surnameController;
  late TextEditingController _nameController;
  
  String _year = 'FE';
  final List<String> _years = ['FE', 'SE', 'TE', 'BE'];
  
  String _sem = 'I';
  final List<String> _sems = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII'];
  
  final List<String> _skillsList = ['Java', 'Python', 'Flutter', 'Nodejs', 'Kotlin', 'Javascript', 'C/C++'];
  Set<String> _selectedSkills = {};
  
  String _gender = 'Male';
  DateTime? _dob;

  @override
  void initState() {
    super.initState();
    _surnameController = TextEditingController(text: widget.profileData.surname);
    _nameController = TextEditingController(text: widget.profileData.name);
    _year = widget.profileData.year;
    _sem = widget.profileData.sem;
    _selectedSkills = widget.profileData.programmingSkills.toSet();
    _gender = widget.profileData.gender;
    _dob = widget.profileData.dob;
  }

  void _clear() {
    setState(() {
      _surnameController.clear();
      _nameController.clear();
      _year = 'FE';
      _sem = 'I';
      _selectedSkills.clear();
      _gender = 'Male';
      _dob = null;
    });
  }

  void _next() {
    if (_formKey.currentState!.validate()) {
      if (_dob == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select your Date of Birth')),
        );
        return;
      }
      
      widget.profileData.surname = _surnameController.text;
      widget.profileData.name = _nameController.text;
      widget.profileData.year = _year;
      widget.profileData.sem = _sem;
      widget.profileData.programmingSkills = _selectedSkills.toList();
      widget.profileData.gender = _gender;
      widget.profileData.dob = _dob;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AcademicInfoPage(profileData: widget.profileData),
        ),
      );
    }
  }

  Future<void> _selectDOB(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(2005),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dob = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Details'),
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
                   Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _surnameController,
                          decoration: const InputDecoration(labelText: 'Surname'),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(labelText: 'Name'),
                          validator: (v) => v!.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _year,
                          decoration: const InputDecoration(labelText: 'Year'),
                          items: _years.map((y) => DropdownMenuItem(value: y, child: Text(y))).toList(),
                          onChanged: (v) => setState(() => _year = v!),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _sem,
                          decoration: const InputDecoration(labelText: 'Semester'),
                          items: _sems.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                          onChanged: (v) => setState(() => _sem = v!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text('Programming Skills', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 4, 
                        ),
                        itemCount: _skillsList.length,
                        itemBuilder: (context, index) {
                          final skill = _skillsList[index];
                          return CheckboxListTile(
                            title: Text(skill),
                            value: _selectedSkills.contains(skill),
                            onChanged: (bool? checked) {
                              setState(() {
                                if (checked == true) {
                                  _selectedSkills.add(skill);
                                } else {
                                  _selectedSkills.remove(skill);
                                }
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text('Gender', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 16),
                  Card(
                    child: Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text('Male'),
                            value: 'Male',
                            groupValue: _gender,
                            onChanged: (v) => setState(() => _gender = v!),
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text('Female'),
                            value: 'Female',
                            groupValue: _gender,
                            onChanged: (v) => setState(() => _gender = v!),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text('Date of Birth', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 16),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_today, color: Colors.deepOrange),
                      title: Text(_dob == null ? 'Select your DOB' : '${_dob!.day}/${_dob!.month}/${_dob!.year}'),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          textStyle: const TextStyle(fontSize: 14),
                        ),
                        onPressed: () => _selectDOB(context),
                        child: const Text('Pick Date'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      OutlinedButton(
                        onPressed: _clear,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          foregroundColor: Colors.deepOrange,
                          side: const BorderSide(color: Colors.deepOrange),
                        ),
                        child: const Text('CLEAR'),
                      ),
                      ElevatedButton(
                        onPressed: _next,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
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
