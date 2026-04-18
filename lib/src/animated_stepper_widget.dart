import 'package:animated_stepper/src/component/circular_painter.dart';
import 'package:animated_stepper/src/component/linear_painter.dart';
import 'package:flutter/material.dart';

enum StepperState {
  /// A step that displays its index in its circle.
  indexed,

  /// A step that displays a tick icon in its circle.
  complete,
}

class AnimatedStepperWidget extends StatefulWidget {
  // Numbers of step created by the widget
  final int totalStep;

  // current active step in the widget
  final int currentStep;

  // current active step in the widget state
  // Default value set to [StepperState.indexed]
  final StepperState currentStepState;

  // to change duration of the stepper widget animation
  // Default value set to [Duration(milliseconds: 1000)]
  final Duration animationDuration;

  // to change animation of the stepper widget
  // Default value set to [Curves.linear]
  final Curve curveAnimation;

  // to change unfinished step bar color
  // Default value set to [Colors.black]
  final Color barColor;

  // to change unfinished or inactive step page number circular widget background color
  // Default value set to [Colors.black]
  final Color backgroundColor;

  // to change current/active step page number circular widget background color
  // Default value set to [Colors.blue]
  final Color activeColor;

  // to change finished step page number circular and linear widget background color
  // Default value set to [Colors.green]
  final Color finishedColor;

  // to change the color of step page number in circular widget text color
  final Color textColor;

  AnimatedStepperWidget({
    Key? key,
    required this.totalStep,
    required this.currentStep,
    this.animationDuration = const Duration(milliseconds: 1000),
    this.curveAnimation = Curves.linear,
    this.barColor = Colors.black,
    this.backgroundColor = Colors.black,
    this.finishedColor = Colors.green,
    this.activeColor = Colors.blue,
    this.textColor = Colors.white,
    this.currentStepState = StepperState.indexed,
  }) : super(key: key) {
    if (totalStep < 1) {
      throw ArgumentError('totalStep cannot be lower than 1');
    }

    if (currentStep < 1) {
      throw ArgumentError('currentStep cannot be lower than zero');
    }

    if (currentStep > totalStep) {
      throw ArgumentError('currentStep cannot be bigger than totalStep');
    }

    if (animationDuration == Duration.zero) {
      throw ArgumentError('animationDuration cannot have zero value');
    }
  }

  @override
  State<AnimatedStepperWidget> createState() => _AnimatedStepperWidgetState();
}

class _AnimatedStepperWidgetState extends State<AnimatedStepperWidget> with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  final ScrollController _scrollController = ScrollController();
  final List<AnimationController> _animationControllers = [];
  final List<Animation> _animations = [];
  final List<double> _percentages = [];

  int get widgetUpperBound => (widget.totalStep * 2) - 1;

  @override
  void initState() {
    // Start stepper animation from the page 1 to the page before the active/current page
    List.generate(widgetUpperBound, (index) {
      final controller = AnimationController(vsync: this, duration: widget.animationDuration);
      final animation = Tween(begin: 0.0, end: 1).animate(
        CurvedAnimation(parent: controller, curve: widget.curveAnimation),
      );

      // Adding new line of data for each list variable for each of total step
      _percentages.add(0);
      _animationControllers.add(controller);
      _animations.add(animation);

      // Animation listener to update the percentage that will be use to render the animation
      _animations[index].addListener(() {
        setState(() {
          _percentages[index] = _animations[index].value?.toDouble();
        });
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      // Start animating the stepper after the initial data in initState function all triggered
      _startForwardAnimatingStepper();
    });
    super.initState();
  }

  @override
  void dispose() {
    for (final controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(AnimatedStepperWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Executed when new active step is lower than previous active step
    if (widget.currentStep < oldWidget.currentStep) {
      _startReverseAnimatingStepper(oldWidget);
    } else if (widget.currentStep > oldWidget.currentStep) {
      // Executed when new active step is higher than previous active step
      _startForwardAnimatingStepper();
    }

    // Executed when totalStep value is changing
    if (oldWidget.totalStep != widget.totalStep) {
      _updateAnimationData(oldWidget.totalStep, widget.totalStep);
    }

    // Executed when currentStepState value is changing to start animating the current step
    if (oldWidget.currentStepState != widget.currentStepState) {
      _animatingCurrentStep();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Material(
      child: SizedBox(
        height: 50,
        width: MediaQuery.of(context).size.width,
        child: ListView.builder(
          controller: _scrollController,
          itemCount: _percentages.length,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            if (index % 2 == 0) {
              // CREATE CIRCULAR WIDGET FOR EACH PAGE NUMBER WHEN INDEX IS AN ODD NUMBER
              return Center(child: _circularWidget(_percentages[index], (index / 2).ceil() + 1));
            } else {
              //CREATE LINEAR WIDGET FOR EACH STEPPER PROGRESS WHEN INDEX IS AN EVEN NUMBER
              return Center(child: _linearWidget(_percentages[index]));
            }
          },
        ),
      ),
    );
  }

  Widget _circularWidget(double percentage, int page) {
    return Container(
      key: const Key("circular"),
      width: 70,
      height: 70,
      padding: EdgeInsets.zero,
      child: CustomPaint(
        painter: CircularPainter(
          progress: percentage,
          unfinishedCircleColor: widget.backgroundColor,
          finishedCircleColor: page == widget.currentStep && widget.currentStepState != StepperState.complete ? widget.activeColor : widget.finishedColor,
        ),
        child: Center(
          child: (percentage >= 1 && page != widget.currentStep) ||
                  (percentage >= 1 && page == widget.currentStep && widget.currentStepState == StepperState.complete)
              ? const Icon(Icons.check, color: Colors.white, size: 24)
              : Text(page.toString(), style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: widget.textColor)),
        ),
      ),
    );
  }

  Widget _linearWidget(double percentage) {
    return Container(
      key: const Key("linear"),
      constraints: const BoxConstraints(maxWidth: 40),
      height: 6,
      padding: EdgeInsets.zero,
      child: CustomPaint(
        painter: LinearPainter(
          progress: percentage,
          unfinishedBarColor: widget.barColor,
          finishedBarColor: widget.finishedColor,
        ),
        child: Container(),
      ),
    );
  }

  void _updateAnimationData(int oldTotalStep, int newTotalStep) {
    if (newTotalStep < oldTotalStep) {
      // Executed if total step value is changing lower than previous value
      final totalReducedStep = oldTotalStep - newTotalStep;

      // Removing data according how much the gap between new total step to previous total step
      List.generate(totalReducedStep * 2, (index) {
        _percentages.removeLast();
        _animationControllers.removeLast();
        _animations.removeLast();
      });
    } else {
      // Executed if total step value is changing higher than previous value
      _percentages.clear();
      _animationControllers.clear();
      _animations.clear();

      List.generate(widgetUpperBound, (index) {
        final controller = AnimationController(vsync: this, duration: widget.animationDuration);
        final animation = Tween(begin: 0.0, end: 1).animate(
          CurvedAnimation(parent: controller, curve: widget.curveAnimation),
        );

        // Adding new line of data for each list variable for each of total step
        _percentages.add(0);
        _animationControllers.add(controller);
        _animations.add(animation);

        // Animation listener to update the percentage that will be use to render the animation
        _animations[index].addListener(() {
          setState(() {
            _percentages[index] = _animations[index].value?.toDouble();
          });
        });
      });
      _startForwardAnimatingStepper();
    }
  }

  // START STEPPER ANIMATION FROM THE PREVIOUS ACTIVE PAGE TO THE NEW ACTIVE PAGE
  void _startForwardAnimatingStepper() {
    int index = 0;

    // prepare the value of interval for each animation to running
    final double animationInterval = 1 / ((widget.currentStep * 2) - 1);

    // Looping to prepare and running the animation through new current active step
    while (index < ((widget.currentStep * 2) - 1)) {
      final controller = _animationControllers[index];

      controller.duration = widget.animationDuration;

      _animations[index] = Tween(begin: 0.0, end: 1).animate(
        CurvedAnimation(
          parent: controller,
          curve: Interval(
            animationInterval * index,
            animationInterval * (index + 1),
            curve: widget.curveAnimation,
          ),
        ),
      );

      controller.forward();
      index++;
    }

    // to animate the listview to scrolling through the active/current step
    bool isIndexReachingNearEnd = index >= widgetUpperBound - 3; // This variable will be use to measure scroll animation to define the position/offset
    final double scrollOffset = isIndexReachingNearEnd && widgetUpperBound - 4 <= 0
        ? 0
        : isIndexReachingNearEnd
            ? (index - 4) * 55
            : (index - 1) * 54; // Position/offset value for the scroll animation

    _scrollController.animateTo(
      scrollOffset,
      duration: widget.animationDuration,
      curve: widget.curveAnimation,
    );
  }

  // START STEPPER ANIMATION IN REVERSE FROM THE PREVIOUS ACTIVE PAGE TO THE NEW ACTIVE PAGE
  void _startReverseAnimatingStepper(AnimatedStepperWidget oldWidget) {
    // prepare data to count the gap between new active step from the previous active step
    final int oldCurrentStep = oldWidget.currentStep;

    int index = oldWidget.currentStepState == StepperState.complete ? (oldCurrentStep * 2) - 1 : (oldCurrentStep * 2) - 2;
    int endOfLoops = (widget.currentStep * 2) - 1;

    // prepare the value of interval for each animation to running
    int intervalIndex = (((oldCurrentStep * 2) - 1) - endOfLoops); // Index that will be use to define the interval of the animation for each step widget

    final double animationInterval = 1 / intervalIndex; // Animation interval value for each step widget

    // Looping to prepare and running the animation through new current active step
    while (index >= endOfLoops) {
      final controller = _animationControllers[index];

      controller.duration = widget.animationDuration;

      _animations[index] = Tween(begin: 0.0, end: 1).animate(
        CurvedAnimation(
          parent: controller,
          curve: Interval(
            animationInterval * (intervalIndex - 1),
            animationInterval * intervalIndex,
            curve: widget.curveAnimation,
          ),
        ),
      );

      controller.reverse();

      index--;
      // stopping the decrement if interval index reaching the number of gap between new and old current step
      if (intervalIndex > 0) {
        intervalIndex--;
      }
    }

    // to animate the listview to scrolling through the active/current step
    _scrollController.animateTo(
      ((widget.currentStep * 2) - 2) * 54,
      duration: widget.animationDuration,
      curve: widget.curveAnimation,
    );
  }

  void _animatingCurrentStep() {
    final controller = _animationControllers[widgetUpperBound - 1];

    controller.duration = widget.animationDuration;

    _animations[widgetUpperBound - 1] = Tween(begin: 0.0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: widget.curveAnimation),
    );

    controller.forward();
  }

  @override
  bool get wantKeepAlive => true;
}
