

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


FirebaseAuth auth = FirebaseAuth.instance;
FirebaseFirestore firestore = FirebaseFirestore.instance;

List<String> categories = [
  "Prime",
  "Appliances",
  "Beauty",
  "Books",
  "Business",
  "Deals",
  "Electronics",
  "Fashion",
  "Furniture",
  "Home",
  "miniTV",
  "Mobiles",
  "More",
  "Movies",
  "Pharmacy",
  "Travel",
];

List<String> carouselPictures = [
  "1",
  "2",
  "3",
  "4",
  "5",
  "6",
  "7",
  "8",
  "9",
];

List<String> todaysDeals = [
  "todaysDeal0.png",
  "todaysDeal1.png",
  "todaysDeal2.png",
  "todaysDeal3.png",
];

List<Map<String, String>> headphonesDeals = [
  {"fileName": "boat", "title": "Boat"},
  {"fileName": "bose", "title": "Bose"},
  {"fileName": "onePlus", "title": "Oneplus"},
  {"fileName": "sony", "title": "Sony"},
];

List<Map<String, String>> clothesDeals = [
  {"fileName": "kurta", "title": "Kurta"},
  {"fileName": "tops", "title": "Tops"},
  {"fileName": "t_shirts", "title": "T-shirts"},
  {"fileName": "view_all", "title": "View All"},
];
