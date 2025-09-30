import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

void main() {
  runApp(const MyApp());
}

/// -------------------- APP ROOT --------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student ID Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 9, 49, 45)),
        useMaterial3: true,
      ),
      home: const StudentForm(),
    );
  }
}

/// -------------------- FORM SCREEN --------------------
class StudentForm extends StatefulWidget {
  const StudentForm({super.key});

  @override
  State<StudentForm> createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _programController = TextEditingController();
  final TextEditingController _deptController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  File? _imageFile; // Mobile only
  Uint8List? _imageBytes; // Web only

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      if (kIsWeb) {
        final bytes = await pickedFile.readAsBytes();
        setState(() => _imageBytes = bytes);
      } else {
        setState(() => _imageFile = File(pickedFile.path));
      }
    }
  }

  void _generateIDCard() {
    if (_formKey.currentState!.validate()) {
      if ((_imageFile == null && _imageBytes == null)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a student photo.")),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StudentIDCard(
            id: _idController.text,
            name: _nameController.text,
            program: _programController.text,
            department: _deptController.text,
            country: _countryController.text,
            imageFile: _imageFile,
            imageBytes: _imageBytes,
          ),
        ),
      );
    }
  }

  Widget _buildTextField(
      TextEditingController controller, String label, bool requiredField) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        validator: (val) {
          if (requiredField && (val == null || val.isEmpty)) {
            return 'Enter $label';
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Form"),
        backgroundColor: const Color.fromARGB(255, 3, 36, 28),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_idController, "Student ID", true),
              _buildTextField(_nameController, "Name", true),
              _buildTextField(_programController, "Program", false),
              _buildTextField(_deptController, "Department", false),
              _buildTextField(_countryController, "Country", false),
              const SizedBox(height: 16),
              Center(
                child: _imageBytes != null
                    ? Image.memory(_imageBytes!, height: 150)
                    : (_imageFile != null
                        ? Image.file(_imageFile!, height: 150)
                        : const Text("No image selected")),
              ),
              ElevatedButton(
                onPressed: _pickImage,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 6, 46, 37),
                    foregroundColor: Colors.white),
                child: const Text("Pick Student Photo"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _generateIDCard,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 6, 46, 37),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15)),
                child: const Text(
                  "Generate ID Card",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// -------------------- NEW ID CARD SCREEN --------------------
class StudentIDCard extends StatelessWidget {
  final String id;
  final String name;
  final String program;
  final String department;
  final String country;
  final File? imageFile;
  final Uint8List? imageBytes;

  const StudentIDCard({
    super.key,
    required this.id,
    required this.name,
    required this.program,
    required this.department,
    required this.country,
    this.imageFile,
    this.imageBytes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Student ID Card'),
        backgroundColor: const Color.fromARGB(255, 3, 36, 28),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 420,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 6, 46, 37),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: double.infinity, padding: const EdgeInsets.only(top: 50, bottom: 50)),
                  const SizedBox(height: 220),

                  // Student Info
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRowWithIcon(
                          icon: Icons.vpn_key,
                          label: 'Student ID',
                          value: id,
                          isHighlighted: true,
                        ),
                        const SizedBox(height: 20),
                        _buildInfoRowWithIcon(
                          icon: Icons.person,
                          label: 'Student Name',
                          value: name,
                        ),
                        const SizedBox(height: 20),
                        _buildInfoRowInline(
                          icon: Icons.school,
                          label: 'Program',
                          value: program,
                        ),
                        const SizedBox(height: 20),
                        _buildInfoRowInline(
                          icon: Icons.account_balance,
                          label: 'Department',
                          value: department,
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(left: 90),
                          child: Row(
                            children: [
                              const Icon(Icons.location_on, size: 22, color: Colors.black87),
                              const SizedBox(width: 12),
                              Text(
                                country,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Footer
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 26, 26, 26),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'A subsidiary organ of OIC',
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),

              // Logo
              Positioned(
                top: 10,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    'assets/images/iutlogo.png',
                    width: 100,
                    height: 120,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.school, size: 60, color: Colors.white);
                    },
                  ),
                ),
              ),

              // University Name
              const Positioned(
                top: 130,
                left: 20,
                right: 20,
                child: Text(
                  'ISLAMIC UNIVERSITY OF TECHNOLOGY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Student Photo
              Positioned(
                top: 160,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 150,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(1),
                      border: Border.all(color: const Color.fromARGB(255, 4, 58, 46), width: 5),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(1),
                      child: (kIsWeb && imageBytes != null)
                          ? Image.memory(imageBytes!, fit: BoxFit.cover)
                          : (imageFile != null)
                              ? Image.file(imageFile!, fit: BoxFit.cover)
                              : const Icon(Icons.person, size: 100, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------- Helpers ----------
  Widget _buildInfoRowWithIcon({
    required IconData icon,
    required String label,
    required String value,
    bool isHighlighted = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 90),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 30, child: Icon(icon, size: 22, color: Colors.black87)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Container(
                  padding: isHighlighted ? const EdgeInsets.symmetric(horizontal: 14, vertical: 6) : null,
                  decoration: isHighlighted
                      ? BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20))
                      : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isHighlighted)
                        Container(width: 10, height: 10, margin: const EdgeInsets.only(right: 20), decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle)),
                      Text(
                        value,
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: isHighlighted ? Colors.white : Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRowInline({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 90),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 30, child: Icon(icon, size: 22, color: Colors.black87)),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500)),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87)),
        ],
      ),
    );
  }
}
