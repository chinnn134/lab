import 'package:flutter_test/flutter_test.dart';
import 'package:lab09_clima/weather_service.dart';
void main(){test('Parses sample JSON without network',(){final w=WeatherData.fromJson('Test',{'time':'2026-01-01T12:00','temperature_2m':25.0,'apparent_temperature':27,'relative_humidity_2m':60,'wind_speed_10m':12,'weather_code':0}); expect(w.temperature,25); expect(w.description,'Clear sky'); expect(w.humidity,60);});}
