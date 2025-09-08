class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    if (numbers.length == 1) {
      return int.parse(numbers);
    }
    //return sum of two numbers
    if(numbers.contains(',')){
      List<String> numbersList = numbers.split(',');
      int sum = 0;
      for (String number in numbersList) {
        sum += int.parse(number);
      }
      return sum;
    }
    return 1;
  }
}
