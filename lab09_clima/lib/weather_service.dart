import 'dart:convert';
import 'package:http/http.dart' as http;
class WeatherData {
  final String place,time; final double temperature,feelsLike,wind; final int humidity,code;
  const WeatherData({required this.place,required this.time,required this.temperature,required this.feelsLike,required this.wind,required this.humidity,required this.code});
  String get description {
    if(code==0)return 'Clear sky'; if(code<=3)return 'Partly cloudy / overcast'; if(code<=48)return 'Fog'; if(code<=57)return 'Drizzle'; if(code<=67)return 'Rain'; if(code<=77)return 'Snow'; if(code<=82)return 'Rain showers'; if(code<=86)return 'Snow showers'; return 'Thunderstorm';
  }
  factory WeatherData.fromJson(String place,Map<String,dynamic> json)=>WeatherData(place:place,time:json['time'] as String,temperature:(json['temperature_2m'] as num).toDouble(),feelsLike:(json['apparent_temperature'] as num).toDouble(),wind:(json['wind_speed_10m'] as num).toDouble(),humidity:(json['relative_humidity_2m'] as num).round(),code:(json['weather_code'] as num).toInt());
}
class WeatherService {
  Future<Map<String,dynamic>> getJson(Uri uri) async {
    final response=await http.get(uri).timeout(const Duration(seconds:15));
    if(response.statusCode!=200) throw Exception('Weather API returned HTTP ${response.statusCode}.');
    return jsonDecode(response.body) as Map<String,dynamic>;
  }
  Future<WeatherData> byCity(String city) async {
    if(city.isEmpty)throw Exception('Enter a city name.');
    final result=await getJson(Uri.https('geocoding-api.open-meteo.com','/v1/search',{'name':city,'count':'1','language':'en','format':'json'}));
    final list=result['results'] as List?;
    if(list==null||list.isEmpty)throw Exception('City not found. Try another name.');
    final item=list.first as Map<String,dynamic>;
    return byCoordinates((item['latitude'] as num).toDouble(),(item['longitude'] as num).toDouble(),[item['name'],item['country']].whereType<String>().join(', '));
  }
  Future<WeatherData> byCoordinates(double lat,double lon,String place) async {
    final result=await getJson(Uri.https('api.open-meteo.com','/v1/forecast',{'latitude':'$lat','longitude':'$lon','current':'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m','timezone':'auto'}));
    return WeatherData.fromJson(place,result['current'] as Map<String,dynamic>);
  }
}
