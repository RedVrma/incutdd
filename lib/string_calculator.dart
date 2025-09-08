class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    List<String> numbersList = numbers.replaceAll('\n', ',').split(',');
    int sum = 0;
    for (String number in numbersList) {
      sum += int.parse(number);
    }
    return sum;
  }
}
