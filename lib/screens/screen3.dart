import 'package:flutter/material.dart';

class Screen3 extends StatefulWidget {
  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  final List<IconData> _facilityIcon = [
    Icons.wifi,
    Icons.dinner_dining,
    Icons.bathtub_outlined,
    Icons.pool,
  ];

  final List<String> _facilityData = ['1 Heater', 'Dinner', '1 Tub', 'Pool'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _customBody());
  }

  // ===========================Body=======================
  Widget _customBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(height: 380),
                SizedBox(
                  height: 340,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/resort.jpg',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Positioned(
                  left: 15,
                  top: 15,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        size: 25,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 15,
                  bottom: 14,
                  child: Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(Icons.favorite, color: Colors.red, size: 23),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Coeurdes Alpes',
                  style: TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Show map',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                Icon(Icons.star, color: Color(0xffDF9652), size: 13),
                Text('4.5', style: TextStyle(fontSize: 13)),
                Text('(355 Reviews)', style: TextStyle(fontSize: 13)),
              ],
            ),
            Text(
              'Aspen is as close as one can get to a storybook alpine town in America. The choose-your-own-adventure possibilities—skiing, hiking, dining shopping and ....',
            ),
            Row(
              spacing: 5,
              children: [
                Text(
                  'Read more',
                  style: TextStyle(fontSize: 17, color: Colors.blue),
                ),
                Icon(Icons.keyboard_arrow_down, color: Colors.blue, size: 24),
              ],
            ),
            // Facility Text
            Text('Facilities', style: TextStyle(fontSize: 22)),
            SizedBox(
              height: 80,
              width: double.infinity,
              child: ListView.builder(
                itemCount: _facilityIcon.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: SizedBox(
                      height: 75,
                      width: 85,
                      child: Card(
                        elevation: 0,
                        color: Colors.blue[50],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              _facilityIcon[index],
                              size: 33,
                              color: Colors.grey,
                            ),
                            Text(
                              _facilityData[index],
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Price', style: TextStyle(fontSize: 15)),
                    Text(
                      "\$199",
                      style: TextStyle(
                        fontSize: 29,
                        color: Color(0xff2DD7A4),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    fixedSize: Size(223, 56),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 5,
                    children: [
                      Text(
                        'Book Now',
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      Icon(Icons.arrow_forward, size: 24, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
