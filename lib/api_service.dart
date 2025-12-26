import 'dart:convert';
import 'place.dart';

class ApiService {

Future<List<Place>> getAllPlace() async {
    await Future.delayed(Duration(seconds: 1));

var data = [
      {"id": 1, "name": "Hoi An", "image": "https://picsum.photos/200/150?random=1", "rating": 4.0},
      {"id": 2, "name": "Sai Gon", "image": "https://picsum.photos/200/150?random=2", "rating": 4.5},
      {"id": 3, "name": "Ha Noi", "image": "https://picsum.photos/200/150?random=3", "rating": 4.2},
      {"id": 4, "name": "Da Nang", "image": "https://picsum.photos/200/150?random=4", "rating": 4.8},
      {"id": 5, "name": "Nha Trang", "image": "https://picsum.photos/200/150?random=5", "rating": 4.3},
      {"id": 6, "name": "Phu Quoc", "image": "https://picsum.photos/200/150?random=6", "rating": 4.6},
];

    List<Place> places = [];
    for(var item in data) {
      places.add(Place.fromJson(item));
    }
    return places;
  }
}
