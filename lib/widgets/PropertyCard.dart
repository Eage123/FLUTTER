import 'package:flutter/material.dart';

class PropertyCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 5))
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network("https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
                height: 200, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Appartement Luxueux", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: Color(0xFF2D5AF7).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text("1,200 €/mois", style: TextStyle(color: Color(0xFF2D5AF7), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(children: [Icon(Icons.location_on, size: 16, color: Colors.grey), Text(" Paris, 8ème")]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}