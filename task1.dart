import 'dart:io';

void main() {
    print('Enter your degree : ');
    String? userInput = stdin.readLineSync();

    if (userInput != null) {
        int score = int.parse(userInput);
        if (score >= 90) {
            print('Excellent');
        } else if (score >= 80) {
            print('very good');
        } else if (score >= 70) {
            print('good');
        } else if (score >= 60) {
            print('accepted');
        } else {
            print('failed');
        }
    }
}