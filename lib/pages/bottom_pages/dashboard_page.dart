import 'package:classwork3/pages/bottom_pages/aoc_page.dart';
import 'package:classwork3/pages/bottom_pages/arithmetic_page.dart';
import 'package:classwork3/pages/bottom_pages/si_page.dart';
import 'package:classwork3/pages/bottom_pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomPage = [AocPage(), SiPage(), ArithmeticPage(), StudentDetailsPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      bottomNavigationBar: BottomNavigationBar(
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
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Student",
          ),
        ],
        backgroundColor: Colors.orange[400],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.purple[200],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
