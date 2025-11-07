import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/dentaku_model.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    print('context.consumerで部分UI更新！');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          textDirection: TextDirection.ltr,
          verticalDirection: VerticalDirection.down,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Consumer<DentakuModel>(
              builder: (context, dentakuModel, child) {
                // final dentakuCount = context.watch<DentakuModel>().counter;
                final dentakuCount = context.read<DentakuModel>().counter;
                return Text(
                  '${dentakuCount}',
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              },
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('1'),
                      child: Text('1'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('2'),
                      child: Text('2'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('3'),
                      child: Text('3'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('+'),
                      child: Text('+'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('4'),
                      child: Text('4'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('5'),
                      child: Text('5'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('6'),
                      child: Text('6'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('-'),
                      child: Text('-'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('7'),
                      child: Text('7'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('8'),
                      child: Text('8'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('9'),
                      child: Text('9'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('*'),
                      child: Text('*'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('0'),
                      child: Text('0'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('C'),
                      child: Text('C'),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('='),
                      child: Text('='),
                    ),
                    ElevatedButton(
                      onPressed:
                          () => context.read<DentakuModel>().keyPress('/'),
                      child: Text('/'),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              '計算式：${context.read<DentakuModel>().keyTrack}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              '計算結果：${context.read<DentakuModel>().keyResult}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: context.read<DentakuModel>().incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
