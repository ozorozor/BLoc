abstract class CalculatorEvent {}

class tambahEvent extends CalculatorEvent {
  final int a, b;
  tambahEvent(this.a, this.b);
}

class kurangEvent extends CalculatorEvent {
  final int a, b;
  kurangEvent(this.a, this.b);
}

class kaliEvent extends CalculatorEvent {
  final int a, b;
  kaliEvent(this.a, this.b);
}

class bagiEvent extends CalculatorEvent {
  final int a, b;
  bagiEvent(this.a, this.b);
}

class resetEvent extends CalculatorEvent {}