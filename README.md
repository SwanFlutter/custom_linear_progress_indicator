[![pub package](https://img.shields.io/pub/v/custom_linear_progress_indicator)](https://pub.dev/packages/custom_linear_progress_indicator)
[![Pub Points](https://img.shields.io/pub/points/custom_linear_progress_indicator)](https://pub.dev/packages/custom_linear_progress_indicator/score)
[![Pub Likes](https://img.shields.io/pub/likes/custom_linear_progress_indicator)](https://pub.dev/packages/custom_linear_progress_indicator/score)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://github.com/SwanFlutter/custom_linear_progress_indicator/blob/main/LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-3.50%2B-02569B.svg?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14%2B-0175C2.svg?logo=dart)](https://dart.dev)
[![GitHub issues](https://img.shields.io/github/issues/SwanFlutter/custom_linear_progress_indicator)](https://github.com/SwanFlutter/custom_linear_progress_indicator/issues)
[![GitHub forks](https://img.shields.io/github/forks/SwanFlutter/custom_linear_progress_indicator)](https://github.com/SwanFlutter/custom_linear_progress_indicator/network/members)
[![GitHub stars](https://img.shields.io/github/stars/SwanFlutter/custom_linear_progress_indicator)](https://github.com/SwanFlutter/custom_linear_progress_indicator/stargazers)
[![Flutter website](https://img.shields.io/badge/flutter-website-deepskyblue.svg)](https://api.flutter.dev/flutter/widgets/CustomPaint-class.html)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux-blue.svg)](https://pub.dev/packages/custom_linear_progress_indicator)

# Custom Linear Progress Indicator

Provides a customizable linear progress indicator widget for Flutter applications, offering animation and visual customization options.

## Features

![20240223_061849](https://github.com/SwanFlutter/custom_linear_progress_indicator/assets/151648897/090007b6-b92c-47c7-abf4-064cb5b5cf7e)

![20241201_000540](https://github.com/user-attachments/assets/fa60c496-1550-45df-9003-3478afe7a13b)


![20241201_062856](https://github.com/user-attachments/assets/30c077d5-2664-4f53-9e5e-9811c8e02a13)


## Getting started

```yaml
dependencies:
  custom_linear_progress_indicator: ^0.1.0

```
## Import

```dart
import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';

```

## Usage

```dart
import 'package:flutter/material.dart';
import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';

CustomLinearProgressIndicator(
  value: 0.6,
  maxValue: 1,
  minHeight: 40,
  borderWidth: 2,
  borderColor: Colors.yellow.shade900,
  borderStyle: BorderStyle.solid,
  colorLinearProgress: Colors.yellow,
  animationDuration: 1000,
  borderRadius: 12,
  linearProgressBarBorderRadius: 8,
  backgroundColor: Colors.green.shade50,
  progressAnimationCurve: Curves.easeInOut,
  showPercent: true,
  percentTextStyle: const TextStyle(fontWeight: FontWeight.bold),
  gradientColors: const [Colors.purple, Colors.blue, Colors.blueAccent],
  onProgressChanged: (value) => debugPrint('Progress: $value'),
)
```

## Interactive example

Run the local example to try the latest changes:

```powershell
Set-Location .\example
flutter run
```

Move the slider or select **One third** to compare `33.33%` with `40 / 120 MB`. Toggle the fill direction, decimal places, and double-tap replay. Double-tapping a bar replays its animation without changing the target. **Reset** sets both targets to zero.

## Custom labels and direction

```dart
CustomLinearProgressIndicator(
  value: 40,
  maxValue: 120,
  minHeight: 40,
  showPercent: true,
  reverse: true,
  enableDoubleTapReset: false,
  progressLabelBuilder: (value, max) => '${value.round()} / ${max.round()} MB',
)
```

- `maxValue` must be positive and finite. Progress is clamped between zero and `maxValue`.
- `showPercent` defaults to `false`. When enabled, the default label shows progress as a percentage of `maxValue`.
- `percentDecimalPlaces` controls the default label precision from 0 to 20, defaulting to 1. A custom `progressLabelBuilder` overrides that label and receives the animated value in the original units and the maximum.
- `reverse` defaults to `false`. Set it to `true` to fill from right to left without mirroring the text.
- `enableDoubleTapReset` defaults to `true`. Set it to `false` to disable replay.
- `onProgressChanged` receives the current animated value in the original units. Set `animationDuration` to `0` for immediate updates.

## Additional information

If you have any issues, questions, or suggestions related to this package, please feel free to contact us at [swan.dev1993@gmail.com](mailto:swan.dev1993@gmail.com). We welcome your feedback and will do our best to address any problems or provide assistance.
For more information about this package, you can also visit our [GitHub repository](https://github.com/SwanFlutter/custom_linear_progress_indicator) where you can find additional resources, contribute to the package's development, and file issues or bug reports. We appreciate your contributions and feedback, and we aim to make this package as useful as possible for our users.

Thank you for using our package, and we look forward to hearing from you!
