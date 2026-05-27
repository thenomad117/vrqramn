import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:upgrader/upgrader.dart';
import 'package:vibration/vibration.dart';
import 'package:vqramn/qr_scanner.dart';
import 'UpgraderMessages.dart';
import 'acerca_de.dart';
import 'data/data_carrucel.dart';
import 'models/model_carrucel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      // Se envuelve el widget principal con UpgradeAlert
      upgrader: Upgrader(
        messages: CustomUpgraderMessages(), // Mensajes personalizados
        debugDisplayAlways: false, // Mostrar siempre el mensaje para pruebas
      ),
      child: PopScope(
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            elevation: 5,
            backgroundColor: Color.fromRGBO(159, 34, 65, 1.0),
            flexibleSpace: SafeArea(top: true,
              child: Image.asset('assets/images/finalbanner.png', fit: BoxFit.cover),),
            toolbarHeight: 65,
          ),
          body: Stack(
            children: [
              Container(color: Color.fromRGBO(159, 34, 65, 1.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: CarouselSlider.builder(
                        itemCount: carrierImages.length,
                        itemBuilder: (context, index, realIndex) {
                          return CardImages(carrierImages: carrierImages[index],);
                        },
                        options: CarouselOptions(
                          height: double.infinity,
                          autoPlay: true,
                          aspectRatio: 16 / 9,
                          autoPlayCurve: Curves.easeInOut,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true,
                          autoPlayInterval: const Duration(seconds: 5),
                          scrollDirection: Axis.horizontal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(padding: const EdgeInsets.only(top: 350), //
                child: Container(alignment: Alignment.center,
                  child: ElevatedButton(onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const QrCodeScanner())); //QrCodeScanner//FormSicapam//FormSigem
                    },
                    style: ElevatedButton.styleFrom(
                      fixedSize: Size(320, 60),
                      backgroundColor: Color.fromRGBO(159, 34, 65, 1.0),
                      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 26, fontFamily: 'Montserrat'),
                      shape: const BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(3.0)),),
                      shadowColor: const Color.fromRGBO(159, 34, 65, 1.0),
                    ),
                    child: const Text.rich(TextSpan(children: [ WidgetSpan(child: Icon(Icons.qr_code_2, color: Colors.white,)),
                          TextSpan(text: 'Escanear Documento', style: TextStyle(color: Colors.white, fontSize: 22, fontFamily: 'Montserrat')),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.orangeAccent,
            child: const Icon(Icons.info_rounded),
            onPressed: () async {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AcercaDe()));
              Vibration.vibrate();
            },
          ),
        ),
        canPop: false,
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
      height: double.infinity,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: () {},
          child: Stack(
            children: [
              Container(color: Color.fromRGBO(159, 34, 65, 1.0), // Cambia el color según tu preferencia
              ),
              // Imagen encima del fondo
              Image.asset(carrierImages.image, fit: BoxFit.cover, width: double.infinity, height: double.infinity,),
            ],
          ),
        ),
      ),
    );
  }
}