import 'package:classwork3/models/si_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfield_widget.dart';
import 'package:flutter/widgets.dart';

class SiPage extends StatefulWidget {
  const SiPage({super.key});

  @override
  State<SiPage> createState() => _SiPageState();
}

class _SiPageState extends State<SiPage> {
    final TextEditingController principalController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  String? result;
  final _gap = SizedBox(height: 8);

  //Key
  final _globalKey = GlobalKey<FormState>();

  //Interest calcultion
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;
    final principle = double.parse(principalController.text.trim());
    final time = double.parse(timeController.text.trim());
    final rate = double.parse(rateController.text.trim());

    final SIModel siModel = SIModel(
      principle: principle,
      rate: rate,
      time: time,
    );
    final answer = siModel.calculateSI();

    setState(() {
      result = "$answer";
    });
  }

  //controller
  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: Column(
            children: [
              MyTextFieldWidget(
                controller: principalController,
                labelText: "Enter principal.",
                errorText: "Please enter a principle",
              ),

              _gap,
              MyTextFieldWidget(
                controller: timeController,
                labelText: "Enter time.",
                errorText: "Please enter a time",
              ),

              _gap,
              MyTextFieldWidget(
                controller: rateController,
                labelText: "Enter rate.",
                errorText: "Please enter a rate",
              ),

              _gap,
              MyButtonWidget(text: "SI", onPressed: calculate),

              _gap,
              _gap,

              Text(
                "Interest : ${result ?? ''}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
