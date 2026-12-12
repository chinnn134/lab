import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
void main(){TestWidgetsFlutterBinding.ensureInitialized(); test('Seven bundled audio files',() async { for(var i=1;i<=7;i++){final data=await rootBundle.load('assets/audio/note$i.wav'); expect(data.lengthInBytes,greaterThan(44)); }});}
