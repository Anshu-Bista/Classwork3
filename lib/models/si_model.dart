class AreaCircleModel {
  final double radius;

  AreaCircleModel({
    required this.radius,
  });

  double calculateArea() {
    return 3.14159 * radius * radius;
  }
}