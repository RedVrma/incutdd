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
    List<int> negativeNumbers = [];

    for (String number in numbersList) {
      if (number.isNotEmpty) {
        int parsedNumber = int.parse(number);

        if (parsedNumber < 0) {
          negativeNumbers.add(parsedNumber);
        }else if (parsedNumber <= 1000) {
          sum += parsedNumber;
        }
      }
    }

    if (negativeNumbers.isNotEmpty) {
      throw ArgumentError('negatives not allowed - $negativeNumbers');
    }

    return sum;
  }
}
