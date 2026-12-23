
import 'package:classwork3/models/aoc_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfield_widget.dart';
import 'package:flutter/widgets.dart';

class AocPage extends StatefulWidget {
  const AocPage({super.key});

  @override
  State<AocPage> createState() => _AocPageState();
}

class _AocPageState extends State<AocPage> {
  final TextEditingController radius = TextEditingController();

  double area = 0;

  final _globalKey = GlobalKey<FormState>();
  final _gap = const SizedBox(height: 8);

  void calculateArea() {
    if (_globalKey.currentState!.validate()) {
      final r = double.parse(radius.text.trim());

      if (r < 0) {
        return;
      }

      final model = AreaCircleModel(radius: r);

      setState(() {
        area = model.calculateArea();
      });
    }
  }

  @override
  void dispose() {
    radius.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              MyTextFieldWidget(
                controller: radius,
                labelText: "Enter radius",
                errorText: "Please enter the radius",
              ),

              _gap,

              MyButtonWidget(
                text: "Calculate Area",
                onPressed: calculateArea,
              ),

              _gap,

              Text(
                "Area: $area",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
