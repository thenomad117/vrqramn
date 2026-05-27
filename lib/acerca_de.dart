import 'package:easter_egg_trigger/easter_egg_trigger.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AcercaDe extends StatelessWidget {
  const AcercaDe({super.key});

  Future<String> _getVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    return version;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: Scaffold(
        backgroundColor: Color.fromRGBO(159, 34, 65, 1.0), // #9F2241
        appBar: AppBar(
          elevation: 5,
          backgroundColor: Color.fromRGBO(159, 34, 65, 1.0),  //#691C32
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Acerca de :",
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold),
              )],
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            color: Colors.white,
            onPressed: (){
              Navigator.pop(context);
            },
          ),
        ),
        body: Card(
          margin:const EdgeInsets.all(8.0),
          elevation: 9,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(color: Colors.black, width: 1),
            borderRadius: BorderRadius.circular(40),
          ), //0xffAEC1D3 el color base de la antigua app
          child: SizedBox(
            //width: double.infinity,
            height: 500,
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: EasterEggTrigger(
                    action: () => Fluttertoast.showToast(
                        msg: "¡Uoooh!, ¡Me has encontrado!",
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.CENTER,
                        timeInSecForIosWeb: 6,
                        textColor: Colors.white,
                        fontSize: 40
                    ),
                    codes: const [
                      EasterEggTriggers.SwipeLeft,
                      EasterEggTriggers.SwipeUp,
                      EasterEggTriggers.SwipeRight,
                      EasterEggTriggers.SwipeDown,
                    ],
                    child:  Image.asset('assets/images/gobmexico.png', height: 110, width: 500, fit: BoxFit.fitWidth,),
                  ),
                ),
                const ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text("CUALQUIER DUDA FAVOR DE COMUNICARSE A LA EXT.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                const ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text("1821, 7819 Y 6249",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                const ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text("Correo: direcap.sistemas.proyectos@semar.gob.mx",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: FutureBuilder<String>(
                          future: _getVersion(),
                          builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
                            if (snapshot.hasData) {
                              return Text("VTM Version App: ${snapshot.data}",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              );
                            } else if (snapshot.hasError) {
                              return Text('Error al obtener la versión');
                            } else {
                              return const CircularProgressIndicator();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15,),
                Image.asset('assets/images/FooterV2.png', height: 75, width: 1000, fit: BoxFit.cover),
                // Step 2
                const SizedBox(height: 50,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}