import 'package:flutter/material.dart';

class StateAnimationWidget extends StatefulWidget {
  const StateAnimationWidget({super.key});

  @override
  State<StateAnimationWidget> createState() => _StateAnimationWidgetState();
}

class _StateAnimationWidgetState extends State<StateAnimationWidget> {
  bool _pressed = false;
  bool _loading = false;
  double _radius = 8.0;

  void _simulateLoad() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pressed state — отзывчивость при нажатии'),
          const SizedBox(height: 8),
          GestureDetector(
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              transform: Matrix4.identity()..scale(_pressed ? 0.96 : 1.0),
              width: 160,
              height: 48,
              decoration: BoxDecoration(
                color: _pressed ? Colors.blue.shade700 : Colors.blue,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: _pressed ? 2 : 6,
                    offset: Offset(0, _pressed ? 1 : 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                'Нажми и держи',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 24),
          const Text('Loading state — кнопка меняется на индикатор'),
          const SizedBox(height: 8),
          Center(
            child: AnimatedCrossFade(
              firstChild: ElevatedButton(
                onPressed: _loading ? null : _simulateLoad,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text('Начать загрузку'),
                ),
              ),
              secondChild: const SizedBox(
                width: 48,
                height: 48,
                child: Center(child: CircularProgressIndicator()),
              ),
              crossFadeState: _loading
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ),

          const SizedBox(height: 24),
          const Text('Смена параметров — плавное изменение углов скругления'),
          const SizedBox(height: 8),
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              width: 160,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(_radius),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Скругление',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          Slider(
            value: _radius,
            min: 0,
            max: 40,
            onChanged: (v) => setState(() => _radius = v),
          ),
        ],
      ),
    );
  }
}
