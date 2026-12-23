import 'package:classwork3/models/arithmetic_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;
  final _gap = SizedBox(height: 8);

  //UI

  //operation calculation
  void calculate(String operator) {
    //paila check garne validators passed
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );

    final answer = arithmeticModel.calculate(operator);

    setState(() {
      //page refresh
      if (answer == null) {
        result = operator == "/" ? "Cannot divide by zero" : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  //Key
  final _globalKey = GlobalKey<FormState>();

  //controller
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: Column(
            children: [
              //Components
              MyTextFieldWidget(
                controller: firstController,
                labelText: "Enter first no.",
                errorText: "Please enter first no.",
              ),

              _gap,
              MyTextFieldWidget(
                controller: secondController,
                labelText: "Enter second no.",
                errorText: "Please enter second no.",
              ),
              _gap,
              MyButtonWidget(text: "Add", onPressed: () => calculate('+')),
              MyButtonWidget(text: "Subract", onPressed: () => calculate('-')),
              MyButtonWidget(text: "Multiply", onPressed: () => calculate('*')),
              MyButtonWidget(text: "Divide", onPressed: () => calculate('/')),
              Text(
                "$result",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
