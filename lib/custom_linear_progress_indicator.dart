library;

import 'package:custom_linear_progress_indicator/src/widget/custom_progress_bar_painter.dart';
import 'package:material_ui/material_ui.dart';

class CustomLinearProgressIndicator extends StatefulWidget {
  /// Current progress, clamped to the range from zero to [maxValue].
  final double value;

  /// Fills the bar from right to left without mirroring its label.
  final bool reverse;

  /// Number of decimal places in the default percentage label (0 to 20).
  final int percentDecimalPlaces;

  /// Whether double tapping replays the progress animation from zero.
  final bool enableDoubleTapReset;

  /// [animationDuration]: An integer controlling the duration of the progress animation in milliseconds.
  final int animationDuration;

  /// /// [borderRadius]: A double value controlling the overall border radius of the progress bar.
  final double borderRadius;

  /// [borderColor]: A Color value specifying the color of the progress bar's border.
  final Color borderColor;

  /// [borderStyle]: A BorderStyle value defining the style of the border (e.g., solid, dashed).
  final BorderStyle borderStyle;

  ///borderWidth: A double value setting the width of the border.
  final double borderWidth;

  /// [backgroundColor]: A Color value representing the background color of the progress bar.
  final Color backgroundColor;

  /// [linearProgressBarBorderRadius]: A double value specifically adjusting the border radius of the linear progress bar element within the overall progress bar.
  final double linearProgressBarBorderRadius;

  /// [minHeight]: A double value setting the minimum height of the progress bar.
  final double minHeight;

  /// [colorLinearProgress]: A Color value indicating the color of the filled progress portion.
  final Color colorLinearProgress;

  /// [onProgressChanged]: A callback function that is triggered when the progress value changes.
  final ValueChanged<double>? onProgressChanged;

  /// [percentTextStyle]: A TextStyle value specifying the text style for the percentage text.
  final TextStyle? percentTextStyle;

  /// [showPercent]: A bool value indicating whether to show the percentage text or not.
  final bool showPercent;

  /// Builds the label displayed when [showPercent] is true.
  ///
  /// The [value] argument is the current animated progress and [maxValue]
  /// is the maximum progress. If null, the default percentage is displayed.
  final String Function(double value, double maxValue)? progressLabelBuilder;

  /// [progressAnimationCurve]: A Curve value specifying the curve for the progress animation.
  final Curve progressAnimationCurve;

  /// [alignment]: An AlignmentGeometry value specifying the alignment of the progress bar within its container.
  final AlignmentGeometry alignment;

  /// Positive, finite progress value corresponding to 100%.
  final double maxValue;

  /// [gradientColors]: A List< Color > value specifying the colors for the gradient fill of the progress bar.
  final List<Color>? gradientColors;

  const CustomLinearProgressIndicator({
    super.key,
    required this.value,
    this.animationDuration = 500,
    this.borderRadius = 0,
    this.borderColor = Colors.black,
    this.borderStyle = BorderStyle.solid,
    this.borderWidth = 1,
    this.backgroundColor = Colors.grey,
    this.linearProgressBarBorderRadius = 0,
    this.colorLinearProgress = Colors.blue,
    this.minHeight = 20,
    this.onProgressChanged,
    this.percentTextStyle,
    this.showPercent = false,
    this.progressLabelBuilder,
    this.progressAnimationCurve = Curves.easeInOut,
    this.alignment = Alignment.center,
    this.maxValue = 1.0,
    this.gradientColors,
    this.reverse = false,
    this.percentDecimalPlaces = 1,
    this.enableDoubleTapReset = true,
  }) : assert(maxValue > 0 && maxValue < double.infinity),
       assert(animationDuration >= 0),
       assert(percentDecimalPlaces >= 0 && percentDecimalPlaces <= 20);

  @override
  State<CustomLinearProgressIndicator> createState() =>
      _CustomLinearProgressIndicatorState();
}

class _CustomLinearProgressIndicatorState
    extends State<CustomLinearProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this)
      ..addListener(_handleProgress);
    _updateAnimation();
  }

  void _handleProgress() {
    setState(() {});
    widget.onProgressChanged?.call(
      _animationController.value * widget.maxValue,
    );
  }

  void _updateAnimation() {
    final target = widget.value.clamp(0.0, widget.maxValue) / widget.maxValue;
    _animationController.animateTo(
      target,
      duration: Duration(milliseconds: widget.animationDuration),
      curve: widget.progressAnimationCurve,
    );
  }

  @override
  void didUpdateWidget(CustomLinearProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.maxValue != widget.maxValue ||
        oldWidget.animationDuration != widget.animationDuration ||
        oldWidget.progressAnimationCurve != widget.progressAnimationCurve) {
      _updateAnimation();
    }
  }

  void _resetAnimation() {
    _animationController.reset();
    _updateAnimation();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _animationController.value;
    final currentValue = progress * widget.maxValue;

    return GestureDetector(
      onDoubleTap: widget.enableDoubleTapReset ? _resetAnimation : null,
      child: SizedBox(
        height: widget.minHeight,
        child: Stack(
          children: [
            CustomPaint(
              painter: CustomProgressBarPainter(
                value: progress,
                reverse: widget.reverse,
                borderRadius: widget.borderRadius,
                borderColor: widget.borderColor,
                borderStyle: widget.borderStyle,
                borderWidth: widget.borderWidth,
                backgroundColor: widget.backgroundColor,
                valueColor: widget.colorLinearProgress,
                linearProgressBarBorderRadius:
                    widget.linearProgressBarBorderRadius,
                gradientColors: widget.gradientColors,
              ),
              size: Size.infinite,
            ),
            if (widget.showPercent)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Align(
                  alignment: widget.alignment,
                  child: Text(
                    widget.progressLabelBuilder?.call(
                          currentValue,
                          widget.maxValue,
                        ) ??
                        '${(progress * 100).toStringAsFixed(widget.percentDecimalPlaces)}%',
                    style: widget.percentTextStyle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
