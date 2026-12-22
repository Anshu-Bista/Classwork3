class SIModel {
  final double principle;
  final double rate;
  final double time;

  SIModel({
    required this.principle,
    required this.rate,
    required this.time,
  });

  double calculateSI(){
    return (principle * time * rate) / 100;
  }
}
