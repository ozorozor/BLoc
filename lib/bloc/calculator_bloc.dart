import 'package:bloc/bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(calculatorInitial()) {

    on<tambahEvent>((event, emit) {
      emit(calculatorResult(event.a + event.b));
    });

    on<kurangEvent>((event, emit) {
      emit(calculatorResult(event.a - event.b));
    });

    on<kaliEvent>((event, emit) {
      emit(calculatorResult(event.a * event.b));
    });

    on<bagiEvent>((event, emit) {
      if (event.b == 0) {
        emit(calculatorError("Tidak bisa dibagi 0"));
      } else {
        emit(calculatorResult(event.a ~/ event.b));
      }
    });

    on<resetEvent>((event, emit) {
      emit(calculatorResult(0));
    });

  }
}
