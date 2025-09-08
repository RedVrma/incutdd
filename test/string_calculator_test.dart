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
        expect(calculator.add('//|\n1|2|3'), 6);
      });

      test('should handle multiple delimiters', () {
        expect(calculator.add("//;#&^&\n1;#&^&2;#&^&5;#&^&7"), 15);
      });

      test('should throw an exception for a single negative number', () {
        expect(
              () => calculator.add('-1'),
          throwsA(isA<ArgumentError>().having(
                (e) => e.message,
            'message',
            'negatives not allowed - [-1]',
          )),
        );
      });

      test('should throw an exception listing all negative numbers', () {
        expect(
              () => calculator.add('2,-4,3,-5'),
          throwsA(isA<ArgumentError>().having(
                (e) => e.message,
            'message',
            'negatives not allowed - [-4, -5]',
          )),
        );
      });

      test('should ignore numbers greater than 1000', () {
        expect(calculator.add('2,1001'), 2);
      });

      test('should support delimiters of any length', () {
        expect(calculator.add('//[***]\n1***2***3'), 6);
      });

      test('should support multiple delimiters', () {
        expect(calculator.add('//[*][%]\n1*2%3'), 6);
      });

      test('should support multiple delimiters with length longer than one char', () {
        expect(calculator.add('//[**][%%]\n1**2%%3'), 6);
      });

  });
}
