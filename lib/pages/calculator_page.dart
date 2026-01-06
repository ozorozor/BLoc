import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/calculator_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorPage extends StatelessWidget {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 300,
          height: 500,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  _inputBox("ANGKA 1", aController),
                  SizedBox(width: 10),
                  _inputBox("ANGKA 2", bController),
                ],
              ),

              SizedBox(height: 20),

              /// BUTTON OPERASI
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      child: const Text("+"),
                      onPressed: () {
                        final a = int.tryParse(aController.text) ?? 0;
                        final b = int.tryParse(bController.text) ?? 0;
                        context.read<CalculatorBloc>().add(
                              tambahEvent(a, b),
                            );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      child: const Text("-"),
                      onPressed: () {
                        final a = int.tryParse(aController.text) ?? 0;
                        final b = int.tryParse(bController.text) ?? 0;
                        context.read<CalculatorBloc>().add(
                              kurangEvent(a, b),
                            );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      child: const Text("×"),
                      onPressed: () {
                        final a = int.tryParse(aController.text) ?? 0;
                        final b = int.tryParse(bController.text) ?? 0;
                        context.read<CalculatorBloc>().add(
                              kaliEvent(a, b),
                            );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      child: const Text("÷"),
                      onPressed: () {
                        final a = int.tryParse(aController.text) ?? 0;
                        final b = int.tryParse(bController.text) ?? 0;
                        context.read<CalculatorBloc>().add(
                              bagiEvent(a, b),
                            );
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 40),

              /// HASIL
              Text(
                "HASIL",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),

              BlocBuilder<CalculatorBloc, CalculatorState>(
                builder: (context, state) {
                  if (state is calculatorResult) {
                    return Text(
                      state.result.toString(),
                      style: TextStyle(fontSize: 24),
                    );
                  } else if (state is calculatorError) {
                    return Text(
                      state.message,
                      style: TextStyle(color: Colors.red),
                    );
                  }
                  return Text("0", style: TextStyle(fontSize: 24));
                },
              ),

              Spacer(),

              /// RESET
              SizedBox(
                width: double.infinity,
                height: 45,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    aController.clear();
                    bController.clear();
                    context.read<CalculatorBloc>().add(resetEvent());
                  },
                  child: Text("reset"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// INPUT BOX
  Widget _inputBox(String hint, TextEditingController controller) {
    return Expanded(
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }


}
