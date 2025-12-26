import 'package:flutter/material.dart';
import 'api_service.dart';
import 'place.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Place> places = [];
  bool loading = true;
  ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    var result = await apiService.getAllPlace();
    setState(() {
      places = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 20),
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hi Guy!", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text("Where are you going next?", style: TextStyle(color: Colors.white70, fontSize: 16)),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search your destination",
                    border: InputBorder.none,
                    icon: Icon(Icons.search),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.hotel, color: Colors.orange),
                    ),
                    SizedBox(height: 5),
                    Text("Hotels", style: TextStyle(color: Colors.white)),
                  ]),
                  Column(children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(color: Colors.red.shade100, borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.flight, color: Colors.red),
                    ),
                    SizedBox(height: 5),
                    Text("Flights", style: TextStyle(color: Colors.white)),
                  ]),
                  Column(children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(10)),
                      child: Icon(Icons.all_inclusive, color: Colors.green),
                    ),
                    SizedBox(height: 5),
                    Text("All", style: TextStyle(color: Colors.white)),
                  ]),
                ],
              ),
            ],
          ),
        ),

        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text("Popular Destinations", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ),
        SizedBox(height: 10),

        Expanded(
          child: loading ? Center(child: CircularProgressIndicator()) :
          GridView.builder(
            padding: EdgeInsets.all(20),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.85,
            ),
            itemCount: places.length,
            itemBuilder: (context, index) {
              var place = places[index];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage(place.image),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
children: [
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Icon(Icons.favorite, color: Colors.red),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(place.name, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Row(children: [
                            Icon(Icons.star, color: Colors.yellow, size: 16),
                            Text(" ${place.rating}", style: TextStyle(color: Colors.white)),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ],
                ),
              );
            },
          ),
        ),
      ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HOME"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
