class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    List<String> numbersList;

    if (numbers.startsWith('//')) {
      List<String> parts = numbers.split('\n');
      String delimiter = parts[0].substring(2);
      String numbersPart = parts[1];

      numbersList = numbersPart.split(delimiter);
    } else {
      numbersList = numbers.replaceAll('\n', ',').split(',');
    }

    int sum = 0;
    for (String number in numbersList) {
      sum += int.parse(number);
    }
    return sum;
  }
}
