import 'package:flutter/foundation.dart';
import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

class DentakuModel with ChangeNotifier {
  int _counter = 0;
  String _keyTrack = '';
  String _beforeKey = '';
  String _keyResult = '';

  int get counter => _counter;
  String get keyTrack => _keyTrack;
  String get beforeKey => _beforeKey;
  String get keyResult => _keyResult;

  void incrementCounter() {
    _counter++;
    print('incrementCounter関数を呼び出しました！');
    notifyListeners(); // 状態が変わったことを通知
  }

  void keyPress(String value) {
    // 計算結果がある場合、画面表示をクリア
    if (_keyResult != '' || _keyTrack == 'Error' || value == 'C') {
      _keyTrack = '';
      _keyResult = '';
      _beforeKey = '';
      notifyListeners(); // 状態が変わったことを通知
      return;
    }

    // 連続して演算子が押された場合、直前の演算子を置き換える
    // print(
    //   '_keyTrack=$_keyTrack _keyTrack.isEmpty=${_keyTrack.isEmpty} value=$value value.contains=${value.contains(RegExp(r'[+\-*/]='))}',
    // );
    if (value.contains(RegExp(r'[+\-*/=]')) && _keyTrack.isEmpty) {
      // print('復号判断！');
      _keyTrack = '';
      _keyResult = '';
      _beforeKey = '';
      notifyListeners(); // 状態が変わったことを通知
      return;
    }

    // 連続して演算子が押された場合、直前の演算子を置き換える
    if (_beforeKey.contains(RegExp(r'[+\-*/]')) &&
        value.contains(RegExp(r'[+\-*/]'))) {
      _beforeKey = value;
      _keyTrack = _keyTrack.substring(0, _keyTrack.length - 1) + value;
      notifyListeners(); // 状態が変わったことを通知
      return;
    }
    // イコールが押された場合、計算を実行する
    if (value == '=') {
      // Simple evaluation logic (only handles +, -, *, / with two operands)
      try {
        // 文字列から数式を作る
        final exp = Parser().parse(_keyTrack);
        // コンテキスト（変数などをバインドするためのもの。今回は不要なら空でOK）
        final context = ContextModel();
        // 評価
        final double result = exp.evaluate(EvaluationType.REAL, context);
        _keyResult = result.toInt().toString();
      } catch (e) {
        _keyTrack = 'Error';
      }
      notifyListeners(); // 状態が変わったことを通知
      return;
    }
    // 通常のキー入力の場合、計算式に追加する
    _keyTrack = _keyTrack + value;
    _beforeKey = value;
    print('keyPress関数を呼び出しました！');
    //計算結果がある場合、画面表示をクリア

    notifyListeners(); // 状態が変わったことを通知
  }
}
