import 'package:animated_stepper/src/animated_stepper_widget.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animated Stepper',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AnimatedStepperDemo(), //const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class AnimatedStepperDemo extends StatefulWidget {
  const AnimatedStepperDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedStepperDemo> createState() => _AnimatedStepperDemoState();
}

class _AnimatedStepperDemoState extends State<AnimatedStepperDemo> {
  final TextEditingController currentStepController = TextEditingController();
  final TextEditingController totalStepController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

  int get upperBound => totalStep;

  int totalStep = 10;
  int currentStep = 3;
  Duration duration = const Duration(milliseconds: 1000);
  Color barColor = Colors.black;
  Color backgroundColor = Colors.black;
  Curve? animationCurve = Curves.linear;

  Color activeColor = Colors.blue;
  Color finishedColor = Colors.green;
  Color textColor = Colors.white;

  StepperState currentStepState = StepperState.indexed;

  bool isTotalStepFieldError = false;
  bool isCurrentStepFieldError = false;
  bool isDurationFieldError = false;

  @override
  void initState() {
    super.initState();

    currentStepController.text = currentStep.toString();
    totalStepController.text = totalStep.toString();
    durationController.text = duration.inMilliseconds.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animated Stepper"),
      ),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              AnimatedStepperWidget(
                totalStep: totalStep,
                currentStep: currentStep,
                animationDuration: duration,
                barColor: barColor,
                curveAnimation: animationCurve!,
                backgroundColor: backgroundColor,
                activeColor: activeColor,
                finishedColor: finishedColor,
                textColor: textColor,
                currentStepState: currentStepState,
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: Row(children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: currentStep > 1
                          ? () {
                              currentStep--;
                              currentStepController.text = currentStep.toString();
                              currentStepState = StepperState.indexed;
                              setState(() {});
                            }
                          : null,
                      child: const Text("Previous"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: currentStepState != StepperState.complete
                          ? () {
                              if (currentStep < upperBound) {
                                currentStep++;
                                currentStepController.text = currentStep.toString();
                                currentStepState = StepperState.indexed;
                              } else {
                                currentStepState = StepperState.complete;
                              }
                              setState(() {});
                            }
                          : null,
                      child: Text(currentStep < upperBound ? "Next" : "Submit"),
                    ),
                  )
                ]),
              ),
              Container(
                margin: const EdgeInsets.only(top: 16, bottom: 8),
                child: TextFormField(
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      int tempValue = int.parse(value);
                      if (tempValue <= 0 || tempValue < currentStep) {
                        isTotalStepFieldError = true;
                      } else if (tempValue > 0) {
                        totalStep = int.parse(value);
                        isTotalStepFieldError = false;
                      }
                      setState(() {});
                    }
                  },
                  controller: totalStepController,
                  decoration: InputDecoration(
                    label: const Text("Total Step"),
                    border: const OutlineInputBorder(),
                    errorText: isTotalStepFieldError ? "Total step value cannot be <= 0 or lower than current step" : null,
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      int tempValue = int.parse(value);

                      if (tempValue <= 0 || tempValue > totalStep) {
                        isCurrentStepFieldError = true;
                      } else if (tempValue > 0) {
                        currentStep = int.parse(value);
                        isCurrentStepFieldError = false;
                      }
                      setState(() {});
                    }
                  },
                  controller: currentStepController,
                  decoration: InputDecoration(
                    label: const Text("Current Step"),
                    border: const OutlineInputBorder(),
                    errorText: isCurrentStepFieldError ? "Current step value cannot be <= 0 or higher than total step" : null,
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      int tempValue = int.parse(value);
                      if (tempValue <= 0 || tempValue > totalStep) {
                        isDurationFieldError = true;
                      } else if (tempValue > 0) {
                        duration = Duration(milliseconds: tempValue);
                        isDurationFieldError = false;
                      }
                      setState(() {});
                    }
                  },
                  controller: durationController,
                  decoration: InputDecoration(
                    label: const Text("Duration (ms)"),
                    border: const OutlineInputBorder(),
                    errorText: isDurationFieldError ? "Duration value cannot be <= 0" : null,
                  ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: DropdownButtonFormField(
                  decoration: const InputDecoration(
                    label: Text("Animation Curve"),
                    border: OutlineInputBorder(),
                  ),
                  value: animationCurve,
                  onChanged: ((value) {
                    setState(() {
                      animationCurve = value;
                    });
                  }),
                  items: const [
                    DropdownMenuItem(
                      value: Curves.linear,
                      child: Text("Linear"),
                    ),
                    DropdownMenuItem(
                      value: Curves.bounceIn,
                      child: Text("Bounce In"),
                    ),
                    DropdownMenuItem(
                      value: Curves.bounceOut,
                      child: Text("Bounce Out"),
                    ),
                    DropdownMenuItem(
                      value: Curves.easeIn,
                      child: Text("Ease In"),
                    ),
                    DropdownMenuItem(
                      value: Curves.easeOut,
                      child: Text("Ease Out"),
                    ),
                  ],
                  isExpanded: true,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: barColor),
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ColorPickerDialog(
                          selectedColor: barColor,
                          callback: (color) {
                            barColor = color;
                            setState(() {});
                          },
                        );
                      });
                },
                child: Text(
                  "Bar Color",
                  style: TextStyle(color: barColor == Colors.white ? Colors.black : textColor),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ColorPickerDialog(
                          selectedColor: backgroundColor,
                          callback: (color) {
                            backgroundColor = color;
                            setState(() {});
                          },
                        );
                      });
                },
                child: Text(
                  "Background Color",
                  style: TextStyle(color: backgroundColor == Colors.white ? Colors.black : textColor),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: activeColor),
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ColorPickerDialog(
                          selectedColor: activeColor,
                          callback: (color) {
                            activeColor = color;
                            setState(() {});
                          },
                        );
                      });
                },
                child: Text(
                  "Active Color",
                  style: TextStyle(color: activeColor == Colors.white ? Colors.black : textColor),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: finishedColor),
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ColorPickerDialog(
                          selectedColor: finishedColor,
                          callback: (color) {
                            finishedColor = color;
                            setState(() {});
                          },
                        );
                      });
                },
                child: Text(
                  "Finished Color",
                  style: TextStyle(color: finishedColor == Colors.white ? Colors.black : textColor),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: textColor),
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return ColorPickerDialog(
                          selectedColor: textColor,
                          callback: (color) {
                            textColor = color;
                            setState(() {});
                          },
                        );
                      });
                },
                child: Text(
                  "Text Color",
                  style: TextStyle(color: textColor == Colors.white ? Colors.black : textColor),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class ColorPickerDialog extends StatefulWidget {
  final Color selectedColor;
  final ValueSetter<Color> callback;

  const ColorPickerDialog({Key? key, required this.selectedColor, required this.callback}) : super(key: key);

  @override
  State<ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<ColorPickerDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Expanded(child: Text("Color Picker")),
            InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.clear),
            )
          ]),
          ColorPicker(
            // Use the screenPickerColor as start color.
            color: widget.selectedColor,
            // Update the screenPickerColor using the callback.
            onColorChanged: (Color color) => widget.callback.call(color),
            width: 44,
            height: 44,
            borderRadius: 22,
            heading: Text(
              'Select color',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            subheading: Text(
              'Select color shade',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ]),
      ),
    );
  }
}
