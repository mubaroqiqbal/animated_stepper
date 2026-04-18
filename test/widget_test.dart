import 'package:animated_stepper/src/animated_stepper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Value of each parameter test', (WidgetTester tester) async {
    final localWidget = AnimatedStepperWidget(
      totalStep: 5,
      currentStep: 3,
      animationDuration: const Duration(milliseconds: 1000),
      curveAnimation: Curves.easeInCubic,
      barColor: Colors.red,
      backgroundColor: Colors.blue,
      activeColor: Colors.deepOrange,
      finishedColor: Colors.greenAccent,
      textColor: Colors.grey,
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: localWidget)),
    );

    // Verify that stepper widget created right parameters value.
    expect(localWidget.totalStep, 5);
    expect(localWidget.currentStep, 3);
    expect(localWidget.animationDuration.inMilliseconds, 1000);
    expect(localWidget.curveAnimation, Curves.easeInCubic);
    expect(localWidget.barColor, Colors.red);
    expect(localWidget.backgroundColor, Colors.blue);
    expect(localWidget.activeColor, Colors.deepOrange);
    expect(localWidget.finishedColor, Colors.greenAccent);
    expect(localWidget.textColor, Colors.grey);
  });

  testWidgets('Total Linear/Circular component created test', (WidgetTester tester) async {
    const totalStep = 5;

    final localWidget = AnimatedStepperWidget(
      totalStep: totalStep,
      currentStep: 3,
      animationDuration: const Duration(milliseconds: 1000),
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: localWidget)),
    );

    // Verify that stepper widget created right amount Linear/Circular widget.
    const int totalCircularWidget = totalStep;
    const int totalLinearWidget = totalStep - 1;

    expect(find.byKey(const Key("circular")), findsNWidgets(totalCircularWidget));
    expect(find.byKey(const Key("linear")), findsNWidgets(totalLinearWidget));
  });

  testWidgets('Stepper widget created with <= 0 totalStep value test', (WidgetTester tester) async {
    // Verify that stepper widget created with <= 0 totalStep value will throw an error.
    expect(
      () => AnimatedStepperWidget(
        totalStep: 0,
        currentStep: 3,
        animationDuration: const Duration(milliseconds: 1000),
      ),
      throwsArgumentError,
    );
  });

  testWidgets('Stepper widget created with bigger currentStep value than totalStep value test', (WidgetTester tester) async {
    // Verify that stepper widget created with bigger currentStep value than totalStep value will throw an error.
    expect(
      () => AnimatedStepperWidget(
        totalStep: 2,
        currentStep: 3,
        animationDuration: const Duration(milliseconds: 1000),
      ),
      throwsArgumentError,
    );
  });

  testWidgets('Stepper widget created with <= 0 currentStep value test', (WidgetTester tester) async {
    // Verify that stepper widget created <= 0 currentStep value will throw an error.
    expect(
      () => AnimatedStepperWidget(
        totalStep: 2,
        currentStep: 0,
        animationDuration: const Duration(milliseconds: 1000),
      ),
      throwsArgumentError,
    );
  });

  testWidgets('Stepper widget created with zero value animationDuration test', (WidgetTester tester) async {
    // Verify that stepper widget created wrong with zero value animationDuration will throw an error.
    expect(
      () => AnimatedStepperWidget(
        totalStep: 2,
        currentStep: 2,
        animationDuration: Duration.zero,
      ),
      throwsArgumentError,
    );
  });
}
