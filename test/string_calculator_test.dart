import 'package:flutter_test/flutter_test.dart';
import 'package:incutdd/string_calculator.dart';

void main() {
  group('StringCalculator.Add', (){
      final calculator = StringCalculator();

      test('should return 0 for an empty string', (){
        expect(calculator.add(''), 0);
      });

      test('should return 1 for a string with a single number', (){
        expect(calculator.add('4'), 4);
      });

      test('should return the sum of two numbers', (){
        expect(calculator.add('1,2'), 3);
      });

      test('should return the sum of multiple numbers', (){
        expect(calculator.add('1,2,3,4,5'), 15);
      });

      test('should handle newlines between numbers', (){
        expect(calculator.add('1\n2,3'), 6);
      });

    test('should handle different delimiters', () {
      expect(calculator.add("//;\n1;2;5;7"), 15);
    });
  });
}
