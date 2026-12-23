
import 'package:classwork3/models/student_model.dart';
import 'package:classwork3/widgets/my_snackbar.dart';
import 'package:classwork3/widgets/my_textfield_widget.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({
    super.key,
    required this.lstStudents,
    required this.onViewStudents,
  });

  final List<StudentModel> lstStudents;
  final VoidCallback onViewStudents;

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _formKey = GlobalKey<FormState>();

  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();

  String? _selectedCity;

  final List<String> _cities = [
    "Chitwan",
    "Kathmandu",
    "Pokhara",
  ];

  final _gap = const SizedBox(height: 20);

  void addStudent() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    StudentModel student = StudentModel(
      fname: _fnameController.text.trim(),
      lname: _lnameController.text.trim(),
      city: _selectedCity!,
    );

    setState(() {
      widget.lstStudents.add(student);
      _selectedCity = null;
    });

    _fnameController.clear();
    _lnameController.clear();

    showMySnackBar(
      context: context,
      message: "Student added successfully",
      color: Colors.green,
    );
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _gap,

              MyTextFieldWidget(
                controller: _fnameController,
                labelText: "First Name",
                errorText: "Please enter first name",
                keyboardType: TextInputType.name,
                prefixIcon: Icons.person,
              ),

              _gap,

              MyTextFieldWidget(
                controller: _lnameController,
                labelText: "Last Name",
                errorText: "Please enter last name",
                keyboardType: TextInputType.name,
                prefixIcon: Icons.person_outline,
              ),

              _gap,

              DropdownButtonFormField<String>(
                initialValue: _selectedCity,
                items: _cities.map((city) {
                  return DropdownMenuItem<String>(
                    value: city,
                    child: Text(city),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCity = value;
                  });
                },
                decoration: InputDecoration(
                  labelText: "City",
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please select a city";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: MyButtonWidget(
                      text: "Add Student",
                      onPressed: addStudent,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: MyButtonWidget(
                      text: "View Students",
                      onPressed: widget.onViewStudents,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              Text(
                widget.lstStudents.isEmpty
                    ? "No Data"
                    : "Total Students: ${widget.lstStudents.length}",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.grey.shade400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
