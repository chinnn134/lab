import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'lab_ui.dart';
import 'weather_service.dart';
void main() => runLab('Clima', const WeatherPage(), seed: const Color(0xff0e82bd), dark: true);
class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});
  @override State<WeatherPage> createState() => _WeatherPageState();
}
class _WeatherPageState extends State<WeatherPage> {
  final service = WeatherService(); final city = TextEditingController(text:'Da Nang');
  WeatherData? weather; bool loading=false; String? error;
  @override void initState(){super.initState(); search();}
  Future<void> load(Future<WeatherData> Function() action) async {
    if(loading) return;
    setState(() {loading=true; error=null; weather=null;});
    try {final result=await action(); if(mounted) setState(()=>weather=result);}
    catch(e){if(mounted) setState(()=>error=e.toString());}
    finally {if(mounted) setState(()=>loading=false);}
  }
  Future<void> search() => load(() => service.byCity(city.text.trim()));
  Future<void> gps() => load(() async {
    if(!await Geolocator.isLocationServiceEnabled()) throw Exception('Enable location services.');
    var permission=await Geolocator.checkPermission();
    if(permission==LocationPermission.denied) permission=await Geolocator.requestPermission();
    if(permission==LocationPermission.denied || permission==LocationPermission.deniedForever) throw Exception('Location permission denied. Search by city instead.');
    final pos=await Geolocator.getCurrentPosition().timeout(const Duration(seconds:20));
    return service.byCoordinates(pos.latitude,pos.longitude,'Current location');
  });
  @override void dispose(){city.dispose(); super.dispose();}
  @override Widget build(BuildContext context){final w=weather; return LabScreen(title:'Clima', subtitle:'LAB 09  •  LIVE WEATHER DATA', child: Column(crossAxisAlignment:CrossAxisAlignment.stretch, children:[
    TextField(controller:city, enabled:!loading, onSubmitted:(_)=>search(), decoration:const InputDecoration(labelText:'Search city',border:OutlineInputBorder())), const SizedBox(height:12),
    Row(children:[Expanded(child:FilledButton.icon(onPressed:loading?null:search,icon:const Icon(Icons.search),label:const Text('Search'))),const SizedBox(width:8),IconButton.filledTonal(onPressed:loading?null:gps,icon:const Icon(Icons.my_location),tooltip:'Current location')]),
    const SizedBox(height:20), if(loading) const Center(child:CircularProgressIndicator()),
    if(error!=null) Card(child:Padding(padding:const EdgeInsets.all(16),child:Text(error!))),
    if(w!=null) Card(child:Padding(padding:const EdgeInsets.all(24),child:Column(children:[
      Text(w.place,textAlign:TextAlign.center,style:Theme.of(context).textTheme.headlineSmall), const SizedBox(height:12), Icon(w.code<=1?Icons.wb_sunny_outlined:w.code<=3?Icons.cloud_outlined:Icons.water_drop_outlined,size:76),
      Text('${w.temperature.toStringAsFixed(1)} °C',style:const TextStyle(fontSize:48,fontWeight:FontWeight.bold)),Text(w.description), const SizedBox(height:16),
      Text('Feels like ${w.feelsLike.toStringAsFixed(1)} °C'), Text('Humidity: ${w.humidity}%'),Text('Wind: ${w.wind.toStringAsFixed(1)} km/h'), const SizedBox(height:12),Text('Model time: ${w.time}',textAlign:TextAlign.center),
    ]))), const SizedBox(height:14), const Text('Weather data: Open-Meteo (current model conditions). Internet connection required.',textAlign:TextAlign.center),
  ]));}
}
