import 'package:classwork3/models/student_model.dart';
import 'package:classwork3/widgets/my_snackbar.dart';
import 'package:material_ui/material_ui.dart';

class OutputPage extends StatefulWidget {
  const OutputPage({super.key, required this.lstStudents});

  final List<StudentModel> lstStudents;

  @override
  State<OutputPage> createState() => _OutputPageState();
}

class _OutputPageState extends State<OutputPage> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: widget.lstStudents.isEmpty
          ? const Center(
              child: Text('No Students Found', style: TextStyle(fontSize: 20)),
            )
          : ListView.separated(
              itemCount: widget.lstStudents.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(
                    '${widget.lstStudents[index].fname} ${widget.lstStudents[index].lname}',
                  ),
                  subtitle: Text(widget.lstStudents[index].city),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        widget.lstStudents.removeAt(index);
                      });
                      showMySnackBar(
                        context: context,
                        message: "Student deleted successfully",
                        color: Colors.red,
                      );
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                );
              },
            ),
    );
  }
}
