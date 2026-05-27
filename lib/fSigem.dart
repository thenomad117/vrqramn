import 'dart:convert';
import 'package:flutter/material.dart';
//import 'package:vibration/vibration.dart';
import 'home_screen.dart';
import 'API/DataSigem.dart';

class FormSigem extends StatelessWidget {
  final DataSigem jsonSigemD;

  FormSigem(this.jsonSigemD);

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context).padding.bottom;

    // CORRECCION: WillPopScope configurado para cerrar la pantalla actual
    // en lugar de empujar una nueva HomeScreen.
    return WillPopScope(
      onWillPop: () async {
        // Al retornar true, permitimos que Android cierre la vista y vuelva al scanner
        return Future.value(true);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(children: [
            Image.asset('assets/images/eescudo.jpg'),
            const SizedBox(height: 20),
            buildImageRow(),
            const SizedBox(height: 10),
            buildInfoCard(),
            const SizedBox(height: 10),
            buildDetailsCard(),
          ],
          ),
        ),
        bottomNavigationBar: buildBottomNavigationBar(),
      ),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 10,
      backgroundColor: Color.fromRGBO(159, 34, 65, 1.0),
      title: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Gente de Mar: ", style: TextStyle(color: Colors.white, fontFamily: 'Montserrat', fontWeight: FontWeight.bold,
          ),
          ),
        ],
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        color: Colors.white,
        onPressed: () {
          // CORRECCION: Usamos pop para destruir esta pantalla y volver al scanner
          // que se quedó en pausa esperando.
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget buildImageRow() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Validamos que los objetos existan antes de llamar a las propiedades
        buildImageContainer(jsonSigemD.expediente.foto),
        buildImageContainer(jsonSigemD.expediente.firma),
      ],
    );
  }

  Widget buildImageContainer(String? base64Image) {
    return Expanded(flex: 1,
      child: Container(
        height: 250,
        width: 250,
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(image: DecorationImage(image: getImage(base64Image),
        ),
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    );
  }

  ImageProvider getImage(String? base64Image) {
    try {
      return base64Image != null && base64Image.isNotEmpty
          ? Image.memory(base64.decode(base64Image)).image
          : const AssetImage('assets/images/default.jpg');
    } catch (e) {
      print("Error decodificando imagen: $e");
      return const AssetImage('assets/images/default.jpg');
    }
  }

  Widget buildInfoCard() {
    return Card(elevation: 9, color: Color.fromRGBO(184, 201, 222, 1.0),
      shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFF3A45AB), width: 1), borderRadius: BorderRadius.circular(30),
      ),
      child: const SizedBox(height: 100, width: 400,
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListTile(minVerticalPadding: 0,
              dense: true,
              visualDensity: VisualDensity.compact,
              contentPadding: EdgeInsets.zero,
              title: Text('QR Válido', textAlign: TextAlign.center,
                style: TextStyle(color: Color.fromRGBO(31, 52, 105, 1.0),
                  fontFamily: 'Montserrat',
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ),
            ListTile(minVerticalPadding: -9, dense: true, visualDensity: VisualDensity.compact, contentPadding: EdgeInsets.zero,
              title: Text('Los siguientes datos deben coincidir con el documento presentado.', textAlign: TextAlign.center,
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
    );
  }

  Widget buildDetailsCard() {
    return Card(elevation: 9,
      color: Color.fromRGBO(184, 201, 222, 1.0), //Color(0xFFAEC1D3),
      shape: RoundedRectangleBorder(side: const BorderSide(color: Color(0xFF3A45AB), width: 1), //Color(0xFF262E5E)
        borderRadius: BorderRadius.circular(30),
      ),
      child: Form(
        child: SizedBox(child: Column(
          children: [
            const SizedBox(height: 10),
            ListTile(minVerticalPadding: -0, dense: true, visualDensity: VisualDensity.compact,
              title: Text(jsonSigemD.expediente.licencia.cCategPadre,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color.fromRGBO(31, 52, 105, 1.0),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ),
            ListTile(
              minVerticalPadding: -11,
              dense: true,
              visualDensity: VisualDensity.compact,
              title: Text(
                jsonSigemD.expediente.licencia.cCategoria,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color.fromRGBO(31, 52, 105, 1.0),
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ),
            const SizedBox(height: 25),
            buildListTile(jsonSigemD.expediente.licencia.cFolio, "Folio: "),
            buildListTile(
                "${jsonSigemD.expediente.nombre} ${jsonSigemD.expediente.apPaterno} ${jsonSigemD.expediente.apMaterno}",
                "Nombre: "),
            buildListTile(jsonSigemD.expediente.rfc, "RFC: "),
            buildListTile(jsonSigemD.expediente.curp, "CURP: "),
            buildListTile(
                jsonSigemD.expediente.expediente, "Expediente Médico: "),
            buildListTile(jsonSigemD.expediente.licencia.dtInicio,
                "Fecha de Expedición: "),
            buildListTile(jsonSigemD.expediente.licencia.dtFin,
                "Fecha de Expiración: "),
            buildListTile(
                jsonSigemD.expediente.licencia.cLicencia, "Licencia: "),
            buildListTile(jsonSigemD.expediente.licencia.cLugar,
                "Lugar de Expedición: "),
            const SizedBox(height: 10),
            buildListTile(
                jsonSigemD.expediente.licencia.cFundamento, ""),
            buildListTile(
                jsonSigemD.expediente.licencia.cFojaLibro, "Foja y Libro: "),
            const SizedBox(height: 30),
          ],
        ),
        ),
      ),
    );
  }

  Widget buildListTile(String? value, String label) {
    return value != null && value.isNotEmpty
        ? ListTile(
      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: TextStyle(
                color: Color.fromRGBO(
                    31, 52, 105, 1.0),
                fontFamily: 'Montserrat',
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                color: Color(0xFF3F609B),
                fontFamily: 'Montserrat',
                fontSize: 17,
                fontStyle: FontStyle.normal,
              ),
            ),
          ],
        ),
      ),
      minVerticalPadding: 0,
      dense: true,
      visualDensity: VisualDensity.compact,
    )
        : const SizedBox.shrink();
  }

  Widget buildBottomNavigationBar() {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/FooterV2.png'),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: Colors.black, width: 0),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(1),
          topLeft: Radius.circular(1),
        ),
      ),
    );
  }
}