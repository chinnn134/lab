double calculateBMI(double kg,double cm)=>kg/((cm/100)*(cm/100));
String bmiCategory(double bmi){if(bmi<18.5)return 'Underweight'; if(bmi<25)return 'Normal weight'; if(bmi<30)return 'Overweight'; return 'Obesity range';}
