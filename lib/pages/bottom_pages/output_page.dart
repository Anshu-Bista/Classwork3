import 'package:classwork3/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({super.key, required this.lstStudents});

  final List<StudentModel> lstStudents;

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
    late List<StudentModel> students;

  @override
  void initState() {
    super.initState();
    students = List.from(widget.lstStudents);
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: students.isEmpty
          ? const Center(
              child: Text(
                'No Students Found',
                style: TextStyle(fontSize: 20),
              ),
            )
          : ListView.separated(
              itemCount: students.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(
                    '${students[index].fname} ${students[index].lname}',
                  ),
                  subtitle: Text(students[index].city),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        students.removeAt(index);
                      });
                    },
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                );
              },
            ),
    );
  }
}