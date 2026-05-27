import 'package:flutter/material.dart';
import 'API/DataSicapam.dart';
import 'home_screen.dart';

class FormSicapam extends StatelessWidget {
  final DataSicapam jsonData;
  FormSicapam(this.jsonData);

  @override
  Widget build(BuildContext context) {
    // Verificar si el documento está descartado
    bool isDocumentoDescartado = jsonData.cDocumentoDescartado?.isNotEmpty == true;

    // CORRECCION: WillPopScope con 'return Future.value(true)' permite que el botón físico
    // de Android funcione naturalmente (cerrando esta pantalla) en lugar de crear una nueva Home.
    return WillPopScope(
      onWillPop: () async {
        // Simplemente permitimos cerrar la pantalla para volver al scanner
        return Future.value(true);
      },
      child: Scaffold(backgroundColor: Colors.white,
        appBar: AppBar(elevation: 10,
          backgroundColor: Color.fromRGBO(159, 34, 65, 1.0),
          title: const Row(children: [
            Text("SICAPAM : ", style: TextStyle(color: Colors.white, fontFamily: 'Montserrat', fontWeight: FontWeight.bold),
            )
          ]),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new),
            color: Colors.white,
            onPressed: () {
              // CORRECCION: Cambiado push por pop.
              // Esto cierra esta pantalla y regresa al Scanner (reactivando la cámara).
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Image.asset('assets/images/eescudo.jpg'),
              const SizedBox(height: 20),

              // Ocultar el card de "QR Válido" cuando está descartado
              if (!isDocumentoDescartado)
                Card(
                  elevation: 9,
                  color: Color.fromRGBO(184, 201, 222, 1.0),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Color(0xFF3A45AB), width: 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const SizedBox(
                    height: 100,
                    width: 400,
                    child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        ListTile(
                          minVerticalPadding: 0,
                          dense: true,
                          visualDensity:
                          VisualDensity.compact,
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'QR Válido',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color.fromRGBO(31, 52, 105, 1.0),
                              fontFamily: 'Montserrat',
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              fontSize: 19,
                            ),
                          ),
                        ),
                        ListTile(
                          minVerticalPadding: -9,
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          contentPadding: EdgeInsets.zero,
                          title: Text('Los siguientes datos deben coincidir con el documento presentado.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF3F609B),
                              fontFamily: 'Montserrat',
                              fontStyle: FontStyle.normal,
                              fontSize: 19,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Mostrar card de "DOCUMENTO NO VÁLIDO" si está descartado
              if (isDocumentoDescartado)
                Card(
                  elevation: 9,
                  color: Colors.red[50],
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.red, width: 2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.cancel_rounded, color: Colors.red, size: 30),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text('${jsonData.cDocumentoDescartado!}',//NewCampo
                            style: TextStyle(
                              color: Colors.red[700],
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (isDocumentoDescartado) SizedBox(height: 10),

              Card(elevation: 9, color: Color.fromRGBO(184, 201, 222, 1.0),
                shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFF3A45AB), width: 1), borderRadius: BorderRadius.circular(30),
                ),
                child: SizedBox(child: Form(child: SizedBox(child: Column(children: [
                  const SizedBox(height: 10),
                  buildListTile(jsonData.ICVEGESTORDOC),
                  buildListTile(jsonData.inumsolicitud),
                  buildListTile(jsonData.iejercicio),
                  buildListTile(jsonData.cobses),
                  buildListTile(jsonData.CNOMARCHIVO),
                  buildListTile(jsonData.CCADENAORIGINAL),
                  buildListTile(jsonData.ccadenafirmado),
                  buildListTile(jsonData.ICONSECUTIVO),
                  buildListTile(jsonData.CRFC),
                  buildListTile(jsonData.cnomembarcacion),
                  buildListTile(jsonData.icvevehiculo),
                  buildListTile(jsonData.CNOMBIEN),
                  buildListTile(jsonData.IIDBIEN),
                  buildListTile(jsonData.cmodulo),
                  buildListTile(jsonData.coficina),
                  buildListTile(jsonData.dtregistro),
                  buildListTile(jsonData.INUMARRIBO),
                  buildListTile(jsonData.DTINICIO),
                  buildListTile(jsonData.DTFIN),
                  buildListTile(jsonData.cholograma),
                  buildListTile(jsonData.CPERMISO),
                  buildListTile(jsonData.CMATRICULA),
                  buildListTile(jsonData.cservicio),
                  buildListTile(jsonData.CNAVEGACION),
                  buildListTile(jsonData.dtdescartado),
                  buildListTile(jsonData.cetapa7),
                  buildListTile(jsonData.cCampo1),
                  buildListTile(jsonData.cCampo2),
                  buildListTile(jsonData.cCampo3),
                  buildListTile(jsonData.cCampo4),
                  buildListTile(jsonData.cCampo5),
                  buildListTile(jsonData.cCampo6),
                  buildListTile(jsonData.cCampo7),
                  buildListTile(jsonData.cCampo8),
                  buildListTile(jsonData.cCampo9),
                  buildListTile(jsonData.cCampo10),
                  buildListTile(jsonData.cCampo11),
                  buildListTile(jsonData.cCampo12),
                  buildListTile(jsonData.cCampo13),
                  buildListTile(jsonData.cCampo14),
                  buildListTile(jsonData.cCampo15),
                  buildListTile(jsonData.cCampo16),
                  buildListTile(jsonData.cCampo17),
                  buildListTile(jsonData.cCampo18),
                  buildListTile(jsonData.cCampo19),
                  buildListTile(jsonData.cCampo20),
                  const SizedBox(height: 30),
                ],
                ),
                ),
                ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(height: 75,
          margin: const EdgeInsets.all(0.0),
          decoration: BoxDecoration(image: const DecorationImage(image: AssetImage('assets/images/FooterV2.png'), fit: BoxFit.cover),
            border: Border.all(color: Colors.black, width: 0),
            borderRadius: const BorderRadius.only(topRight: Radius.circular(1), topLeft: Radius.circular(1),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildListTile(String? data) {
    return data?.isNotEmpty == true
        ? ListTile(title: Text(data!, style: const TextStyle(fontFamily: "Montserrat", color: Color.fromRGBO(31, 52, 105, 1.0), fontWeight: FontWeight.bold, fontSize: 19,),
    ),
    )
        : const SizedBox.shrink();
  }
}