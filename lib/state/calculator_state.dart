abstract class CalculatorState {}

class calculatorInitial extends CalculatorState {}

class calculatorResult extends CalculatorState {
  final int result;
  calculatorResult(this.result);
}

class calculatorError extends CalculatorState {
  final String message;
  calculatorError(this.message);
}
