import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../data/data_carrucel.dart';
import '../models/model_carrucel.dart';

class Carousel extends StatefulWidget {
  const Carousel({Key? key}) : super(key: key);

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.red[800],
      appBar: AppBar(
        elevation: 5,
        backgroundColor: Colors.red[800],
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/finalbanner.png'),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 10,),
          CarouselSlider.builder(itemCount: carrierImages.length,
            itemBuilder: (context, index, realIndex){
              //final carrucelImage = carrierImages[index];
              return CardImages(carrierImages: carrierImages[index],);
            },
            options: CarouselOptions(
              height: 650.0,
              autoPlay: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.easeInOut,
              enlargeCenterPage: true,
              enableInfiniteScroll: true,
              autoPlayInterval: Duration(seconds: 5),
              scrollDirection: Axis.horizontal,
            ),
          ),
        ],
      ),
    );
  }
}

class CardImages extends StatelessWidget {
  final carrucel carrierImages;
  const CardImages({Key? key, required this.carrierImages}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          child: Container(
            color: Color.fromRGBO(159, 34, 65, 1.0),
          ),
        ),
      ),
    );
  }
}