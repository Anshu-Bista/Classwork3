class ArithmeticModel {
  final double first;
  final double second;

  ArithmeticModel({
    required this.first,
    required this.second,
  });

  double add() {
    return first + second;
  }

  double subtract() => first - second;

  double multiply() => first * second;

  double? divide() {
    //? for null huna sakcha
    if (second == 0) return null;
    return first / second;
  }

  double? calculate(String operator) {
    switch (operator) {
      case '+':
        return add();
      case '-':
        return subtract();
      case '*':
        return multiply();
      case '/':
        return divide();
      default:
        return null;
    }
  }
}
