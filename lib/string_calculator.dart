class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    List<String> numbersList;

    if (numbers.startsWith('//')) {
      List<String> parts = numbers.split('\n');
      String delimiterLine = parts[0];
      String numbersPart = parts.sublist(1).join('\n');

      // Use a regular expression to find all delimiters within brackets.
      final RegExp multiDelimRegExp = RegExp(r'\[(.*?)\]');
      final Iterable<Match> matches = multiDelimRegExp.allMatches(
        delimiterLine,
      );

      List<String> delimiters = [];
      if (matches.isNotEmpty) {
        // If we find bracketed delimiters, extract them.
        for (final match in matches) {
          delimiters.add(RegExp.escape(match.group(1)!));
        }
      } else {
        delimiters.add(RegExp.escape(delimiterLine.substring(2)));
      }

      // Create a single regex pattern by joining all delimiters with '|'
      final RegExp splitRegex = RegExp(delimiters.join('|'));
      numbersList = numbersPart.split(splitRegex);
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
        } else if (parsedNumber <= 1000) {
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
