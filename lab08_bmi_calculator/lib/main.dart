import 'package:flutter/material.dart';
import 'lab_ui.dart';
import 'bmi.dart';
void main() => runLab('BMI Calculator', const BMIPage(), seed: const Color(0xffec477a), dark: true);
class BMIPage extends StatefulWidget {
  const BMIPage({super.key});
  @override State<BMIPage> createState() => _BMIPageState();
}
class _BMIPageState extends State<BMIPage> {
  double height = 170; int weight = 65, age = 22; String gender = 'Male';
  Widget counter(String label, int value, VoidCallback minus, VoidCallback plus) => Expanded(child: Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [Text(label), Text('$value', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)), Row(mainAxisAlignment: MainAxisAlignment.center, children: [IconButton(onPressed: minus, icon: const Icon(Icons.remove_circle_outline)), IconButton(onPressed: plus, icon: const Icon(Icons.add_circle_outline))])]))));
  @override Widget build(BuildContext context) => LabScreen(title: 'BMI Calculator', subtitle: 'LAB 08  •  BODY MASS INDEX', child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SegmentedButton<String>(segments: const [ButtonSegment(value:'Male', label:Text('Male'), icon:Icon(Icons.male)), ButtonSegment(value:'Female', label:Text('Female'), icon:Icon(Icons.female))], selected: {gender}, onSelectionChanged: (s) => setState(() => gender=s.first)),
    const SizedBox(height: 16), Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [const Text('HEIGHT'), Text('${height.round()} cm', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold)), Slider(value:height, min:100, max:220, divisions:120, label:'${height.round()} cm', onChanged:(v)=>setState(()=>height=v))]))),
    Row(children:[counter('WEIGHT (kg)',weight,()=>setState(() {if(weight>20) weight--;}),()=>setState(() {if(weight<300) weight++;})), counter('AGE',age,()=>setState(() {if(age>18) age--;}),()=>setState(() {if(age<100) age++;}))]),
    const SizedBox(height: 20), FilledButton(onPressed: () {final bmi=calculateBMI(weight.toDouble(),height); Navigator.push(context, MaterialPageRoute(builder: (_) => ResultPage(bmi:bmi)));}, child: const Padding(padding:EdgeInsets.all(14), child:Text('CALCULATE BMI'))),
    const SizedBox(height: 12), const Text('Adult screening only. Age and gender do not change this BMI formula.'),
  ]));
}
class ResultPage extends StatelessWidget {
  final double bmi; const ResultPage({super.key, required this.bmi});
  @override Widget build(BuildContext context) => LabScreen(title:'Your result', subtitle:'ADULT BMI SCREENING', child: Column(children:[
    Text(bmiCategory(bmi), style: Theme.of(context).textTheme.headlineMedium), const SizedBox(height:20), Text(bmi.toStringAsFixed(1), style:const TextStyle(fontSize:72,fontWeight:FontWeight.bold)),
    const Text('General adult reference: 18.5–24.9', textAlign:TextAlign.center), const SizedBox(height:24), const Text('BMI is a screening measure, not a medical diagnosis.', textAlign:TextAlign.center), const SizedBox(height:24), FilledButton(onPressed:()=>Navigator.pop(context),child:const Text('Recalculate')),
  ]));
}
