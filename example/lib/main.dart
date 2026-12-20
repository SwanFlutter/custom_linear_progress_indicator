import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double progress = 60;
  bool reverse = false;
  bool replay = true;
  bool decimals = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progress playground')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Percentage'),
          const SizedBox(height: 12),
          CustomLinearProgressIndicator(
            value: progress,
            maxValue: 120,
            minHeight: 40,
            showPercent: true,
            percentDecimalPlaces: decimals ? 2 : 0,
            reverse: reverse,
            enableDoubleTapReset: replay,
            borderRadius: 20,
            linearProgressBarBorderRadius: 20,
            borderStyle: BorderStyle.none,
            backgroundColor: Colors.blueGrey.shade50,
            gradientColors: const [Colors.cyanAccent, Colors.lightBlueAccent],
            percentTextStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          const Text('Download with custom label'),
          const SizedBox(height: 12),
          CustomLinearProgressIndicator(
            value: progress,
            maxValue: 120,
            minHeight: 40,
            showPercent: true,
            reverse: reverse,
            enableDoubleTapReset: replay,
            progressLabelBuilder: (value, max) =>
                '${value.round()} / ${max.round()} MB',
            borderRadius: 10,
            linearProgressBarBorderRadius: 8,
            backgroundColor: Colors.green.shade50,
            colorLinearProgress: Colors.greenAccent,
            borderColor: Colors.teal,
            borderWidth: 2,
            animationDuration: 800,
            progressAnimationCurve: Curves.easeOut,
          ),
          const SizedBox(height: 20),
          Slider(
            value: progress,
            max: 120,
            divisions: 120,
            label: '${progress.round()} MB',
            onChanged: (value) => setState(() => progress = value),
          ),
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () => setState(() => progress = 0),
                child: const Text('Reset'),
              ),
              TextButton(
                onPressed: () => setState(() => progress = 40),
                child: const Text('One third'),
              ),
              TextButton(
                onPressed: () => setState(() => progress = 120),
                child: const Text('Complete'),
              ),
            ],
          ),
          SwitchListTile(
            title: const Text('Right to left'),
            value: reverse,
            onChanged: (value) => setState(() => reverse = value),
          ),
          SwitchListTile(
            title: const Text('Two decimal places'),
            value: decimals,
            onChanged: (value) => setState(() => decimals = value),
          ),
          SwitchListTile(
            title: const Text('Double tap to replay'),
            value: replay,
            onChanged: (value) => setState(() => replay = value),
          ),
        ],
      ),
    );
  }
}
