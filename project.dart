import 'dart:io'; //Import required to store data from an input.
import 'dart:math';

void main() {
  while (true) {
    var random = Random();
    int numAleatory = random.nextInt(9999);

    stdout.write('Enter your name ->> ');
    String? nameInput = stdin
        .readLineSync(); //We store the input data in a name

    stdout.write('Enter your age ->> ');
    String? ageInput = stdin.readLineSync();

    int age = int.parse(
      ageInput!,
    ); //takes the String and converts it to an integer

    if (age < 18) {
      print("You're not old enough !!");
      break;
    }

    print('Welcome user : $nameInput, Your age the: $age');

    Map<String, dynamic> ProfileUsers = {
      'Name': nameInput,
      'Age': age,
      'Id': numAleatory,
    };

    print('-------UserResisterd-------');
    print('User: ${ProfileUsers['Name']}');
    print('Age:  ${ProfileUsers['Age']}');
    print('Id:   ${ProfileUsers['Id']}');
  }
  exit(0);
}
