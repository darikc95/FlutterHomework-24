import 'package:flutter/material.dart';
import 'state_animation_widget.dart';

class AnimationsExamplesApp extends StatelessWidget {
  const AnimationsExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Анимации — примеры',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ExamplesHome(),
    );
  }
}

class ExamplesHome extends StatefulWidget {
  const ExamplesHome({super.key});

  @override
  State<ExamplesHome> createState() => _ExamplesHomeState();
}

class _ExamplesHomeState extends State<ExamplesHome> {
  int _selected = 0;
  final pages = const [ImplicitAnimationsDemo(), StateAnimationWidget()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Анимации во Flutter — мини-примеры')),
      body: pages[_selected],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selected,
        onTap: (i) => setState(() => _selected = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: 'Implicit',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'State'),
        ],
      ),
    );
  }
}

class ImplicitAnimationsDemo extends StatefulWidget {
  const ImplicitAnimationsDemo({super.key});

  @override
  State<ImplicitAnimationsDemo> createState() => _ImplicitAnimationsDemoState();
}

class _ImplicitAnimationsDemoState extends State<ImplicitAnimationsDemo> {
  bool _toggled = false;
  bool _alignRight = false;
  double _opacity = 1.0;
  double _durationSec = 0.8;
  Curve _curve = Curves.easeInOut;

  static const Map<String, Curve> _curves = {
    'linear': Curves.linear,
    'easeInOut': Curves.easeInOut,
    'easeOut': Curves.easeOut,
    'bounceOut': Curves.bounceOut,
    'elasticOut': Curves.elasticOut,
  };

  @override
  Widget build(BuildContext context) {
    final duration = Duration(milliseconds: (_durationSec * 1000).toInt());

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('AnimatedContainer — изменяются размер/цвет/радиус'),
          const SizedBox(height: 8),
          Center(
            child: AnimatedContainer(
              duration: duration,
              curve: _curve,
              width: _toggled ? 220 : 120,
              height: _toggled ? 120 : 220,
              decoration: BoxDecoration(
                color: _toggled ? Colors.teal : Colors.deepPurple,
                borderRadius: BorderRadius.circular(_toggled ? 32 : 8),
                boxShadow: const [
                  BoxShadow(blurRadius: 8, color: Colors.black26),
                ],
              ),
              child: Center(
                child: TextButton(
                  onPressed: () => setState(() => _toggled = !_toggled),
                  child: const Text('Нажми меня'),
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          const Text('AnimatedOpacity — меняем прозрачность'),
          const SizedBox(height: 8),
          Row(
            children: [
              AnimatedOpacity(
                duration: duration,
                curve: _curve,
                opacity: _opacity,
                child: Container(
                  width: 80,
                  height: 80,
                  color: Colors.orangeAccent,
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () =>
                    setState(() => _opacity = _opacity == 1 ? 0.2 : 1),
                child: const Text('Меняем прозрачность'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            'AnimatedAlign — движение; меняем продолжительность и кривую',
          ),
          const SizedBox(height: 8),
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: AnimatedAlign(
              duration: duration,
              curve: _curve,
              alignment: _alignRight
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 80,
                  height: 64,
                  color: Colors.lightBlueAccent,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton(
                onPressed: () => setState(() => _alignRight = !_alignRight),
                child: const Text('Поехали'),
              ),
              const SizedBox(width: 12),
              Text('Продолжительность: ${_durationSec.toStringAsFixed(2)} сек'),
            ],
          ),

          Slider(
            value: _durationSec,
            min: 0.1,
            max: 3.0,
            divisions: 29,
            label: '${_durationSec.toStringAsFixed(2)} сек',
            onChanged: (v) => setState(() => _durationSec = v),
          ),

          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Кривая:'),
              const SizedBox(width: 12),
              DropdownButton<Curve>(
                value: _curve,
                items: _curves.entries
                    .map(
                      (e) =>
                          DropdownMenuItem(value: e.value, child: Text(e.key)),
                    )
                    .toList(),
                onChanged: (c) =>
                    setState(() => _curve = c ?? Curves.easeInOut),
              ),
              const SizedBox(width: 12),
            ],
          ),
        ],
      ),
    );
  }
}
