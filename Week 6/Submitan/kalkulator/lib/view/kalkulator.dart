  import 'package:flutter/material.dart';


  class Calculator extends StatefulWidget {
    @override
    State<Calculator> createState() => _CalculatorState();
  }

  class _CalculatorState extends State<Calculator>{
    String _display = '0';
    double? _firstOperand;
    String? _operator;
    bool _waitingForSecondOperand = false;

    void _inputDigit(String d){
      setState(() {
        if (d == ',') d = '.';
        if (_waitingForSecondOperand){
          _display = d == '.' ? '0.' : d;
          _waitingForSecondOperand = false;
        } else{
          if (d == '.' && _display.contains('.')) return;
          _display = (_display == '0' && d !='.') ? d: _display + d;
        }
      });
    }

    void _handleOperator(String op){
      setState(() {
        double current = double.tryParse(_display) ?? 0;
        if (_firstOperand == null){
          _firstOperand = current;
        } else if (_operator !=null && !_waitingForSecondOperand){
          _firstOperand = _calculate(_firstOperand!, current, _operator!);
          _display = _formatResult(_firstOperand!);
        }
        _operator = op;
        _waitingForSecondOperand = true;
      });
    }

    double _calculate(double a, double b, String op){
      switch (op){
        case '+':
        return a+b;
        case '-':
        return a-b;
        case 'x':
        return a * b;
        case '÷':
        return b == 0? double.nan : a/b;
        default:
        return b;
      }
    }

    String _formatResult(double v){
      if (v.isNaN) return 'Error';
      if (v % 1 == 0) return v.toInt().toString();
      String s = v.toStringAsFixed(10);
      s = s.replaceFirst(RegExp(r'0+$'), '');
      s = s.replaceFirst(RegExp(r'\.$'),'');
      return s;
    }

    void _handleEqual(){
      setState(() {
        if(_operator == null || _firstOperand == null) return;
        double second = double.tryParse(_display) ?? 0;
        double res = _calculate(_firstOperand!, second, _operator!);
        _display = _formatResult(res);
        _firstOperand = null;
        _operator = null;
        _waitingForSecondOperand = true;
      });
    }

    void _clearAll(){
      setState(() {
          _display = '0';
          _firstOperand = null;
          _operator = null;
          _waitingForSecondOperand = false;
        });
      }
      
      void _toggleSign(){
      setState((){
        if(_display == '0') return;
        if (_display.startsWith('-')) {
          _display = _display.substring(1);
      } else { 
        _display = '-' + _display;
      }
      });  
  }

      void _percent(){
        setState((){
          double cur = double.tryParse(_display) ?? 0;
          cur = cur / 100;
          _display = _formatResult(cur);
        });
      }

    Widget _buildButton(String text, {Color bg = const Color(0xFF303030), Color fg = Colors.white, int flex = 1}){
      return Expanded(
        flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () {
            if (text == 'AC') _clearAll();
            else if (text == '+/-') _toggleSign();
            else if (text == '%') _percent();
            else if (text == '=') _handleEqual();
            else if (text == '+' || text == '-' || text == 'x' || text == '÷') {
              _handleOperator(text);
            } else {
              _inputDigit(text);
            }
          },
      style : ElevatedButton.styleFrom(
        backgroundColor: bg,
        shape: const CircleBorder(),
        padding: const EdgeInsets.symmetric(vertical:20),
        ),
        child: Text(text,
        style: TextStyle(fontSize: 28, color: fg),
        ),
      ),
      ),
      );
    }


    @override
    Widget build(BuildContext context){
      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(child: Column(
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 18, top: 30, bottom:10),
              child: Text(
                _display,
                style: const TextStyle(color: Colors.white, fontSize: 60, fontWeight : FontWeight.w200),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Expanded(child: SizedBox()),
            Column(
              children: [
                Row(
                  children: [
                      _buildButton('AC', bg: Colors.grey),
                      _buildButton('+/-', bg: Colors.grey),
                      _buildButton('%', bg: Colors.grey),
                      _buildButton('÷', bg: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('x', bg: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('-', bg: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('+', bg: Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('0', flex: 2),
                      _buildButton('.', bg: const Color(0xFF303030)),
                      _buildButton('=', bg: Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 12),
            ],
            ),
          ],
        ),
      ),
    );
  }
}


