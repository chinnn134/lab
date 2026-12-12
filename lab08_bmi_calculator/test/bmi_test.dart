import 'package:flutter_test/flutter_test.dart';
import 'package:lab08_bmi_calculator/bmi.dart';
void main(){test('BMI calculation and boundaries',(){expect(calculateBMI(65,170),closeTo(22.49,0.01)); expect(bmiCategory(18.5),'Normal weight'); expect(bmiCategory(25),'Overweight'); expect(bmiCategory(30),'Obesity range');});}
