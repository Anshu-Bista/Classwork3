import 'package:material_ui/material_ui.dart';

class MyTextFieldWidget extends StatelessWidget {
  const MyTextFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 238, 237, 234),
        labelText: labelText,
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.numbers),
        suffixIcon: IconButton(
          onPressed: () {
            controller.clear();
          },
          icon: Icon(Icons.clear),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.black),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
      cursorColor: Colors.indigo,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }

        final number = double.tryParse(value.trim());

        if (number == null || number < 0) {
          return "Please enter a valid number";
        }

        return null;
      },
    );
  }
}
