import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ContainerConfigurator(),
    debugShowCheckedModeBanner: false,
  ));
}

class ContainerConfigurator extends StatefulWidget {
  const ContainerConfigurator({super.key});

  @override
  State<ContainerConfigurator> createState() => _ContainerConfiguratorState();
}

class _ContainerConfiguratorState extends State<ContainerConfigurator> {
  double _width = 100;
  double _height = 100;
  double _topRightRadius = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Конфігуратор контейнера')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(_topRightRadius),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Слайдери (ширина)
            Text('Ширина: ${_width.toStringAsFixed(0)}'),
            Slider(
              min: 50,
              max: 300,
              value: _width,
              onChanged: (value) {
                setState(() {
                  _width = value;
                });
              },
            ),

            // висота
            Text('Висота: ${_height.toStringAsFixed(0)}'),
            Slider(
              min: 50,
              max: 300,
              value: _height,
              onChanged: (value) {
                setState(() {
                  _height = value;
                });
              },
            ),

            // радіус верхнього правого кута
            Text('Радіус верхнього правого кута: ${_topRightRadius.toStringAsFixed(0)}'),
            Slider(
              min: 0,
              max: 100,
              value: _topRightRadius,
              onChanged: (value) {
                setState(() {
                  _topRightRadius = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
