import 'package:classwork3/pages/bottom_pages/aoc_page.dart';
import 'package:classwork3/pages/bottom_pages/arithmetic_page.dart';
import 'package:classwork3/pages/bottom_pages/si_page.dart';
import 'package:classwork3/pages/bottom_pages/student_details_page.dart';
import 'package:classwork3/pages/bottom_pages/output_page.dart';
import 'package:classwork3/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  bool _showStudents = false;

  List<StudentModel> lstStudents = [];

  @override
  Widget build(BuildContext context) {
    List<Widget> lstBottomPage = [
      AocPage(),
      SiPage(),
      ArithmeticPage(),
      StudentDetailsPage(
        lstStudents: lstStudents,
        onViewStudents: () {
          setState(() {
            _showStudents = true;
          });
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _showStudents && _selectedIndex == 3 ? "Student List" : "Dashboard",
        ),
        leading: _showStudents && _selectedIndex == 3
            ? IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _showStudents = false;
                  });
                },
              )
            : null,
      ),

      body: _selectedIndex == 3 && _showStudents
          ? OutputPage(lstStudents: lstStudents)
          : lstBottomPage[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: "Circle"),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "Simple Interest",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Student"),
        ],
        backgroundColor: Colors.orange[400],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
            _showStudents = false;
          });
        },
      ),
    );
  }
}
