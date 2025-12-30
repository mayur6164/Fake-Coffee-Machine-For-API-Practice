import 'dart:async';

Future<String> makeDrink(String drink) async {
  print("Your $drink banani chalu ho gayi hai.");

  await Future.delayed(Duration(seconds: 5));

  if (drink == "Tea") {
    throw Exception("$drink is not availabel.");
  }

  return "Your $drink is Ready ☕";
}

void main() async {
    print("Me shop par aaya.");
  try {
    String result = await makeDrink("Tea");
    print(result);
  } catch (e) {
    print(e);
  }
  try {
    String result2 = await makeDrink("Coffee");
    print(result2);
  } catch (e) {
    print(e);
  }
}
