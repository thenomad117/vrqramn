import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'API/DataSicapam.dart';
import 'API/DataSigem.dart';
import 'API/tokenAccess.dart';
import 'package:http/http.dart' as http;
import 'dart:async' show Future, TimeoutException; // CORRECCION: Importamos TimeoutException
import 'fSicapam.dart';
import 'fSigem.dart';
import 'home_screen.dart';

class QrCodeScanner extends StatefulWidget {
  const QrCodeScanner();
  @override
  _qrCodeScanner createState() => _qrCodeScanner();
}

class _qrCodeScanner extends State<QrCodeScanner> {
  late Size size;
  late final String _SIGEM = "13";
  late final String _SICAPAM = "11";
  dynamic jsonData;
  dynamic jsonSigemD;
  MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  Barcode? result;
  bool _isBuild = false;
  bool _flashEnabled = false;
  bool _frontCamera = false;
  bool _isProcessing = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF9F2241),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Decodificando Código QR  ",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Montserrat-Black',
                )),
            Icon(Icons.qr_code,
              color: Colors.white,
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SizedBox(
        width: size.width,
        height: size.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                color: Color(0xFF9F2241),
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _flashEnabled = !_flashEnabled;
                        });
                        controller.toggleTorch();
                      },
                      child: Icon(
                        _flashEnabled ? Icons.flash_on : Icons.flash_off,
                        size: 48,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _frontCamera = !_frontCamera;
                        });
                        controller.switchCamera();
                      },
                      child: Icon(
                        Icons.flip_camera_android,
                        size: 48,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 16),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 9,
              child: _buildQrView(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    final scanArea = (MediaQuery.of(context).size.width < 0 ||
        MediaQuery.of(context).size.height < 0)
        ? 0.0
        : 0.0;

    return Stack(
      children: [
        MobileScanner(
          controller: controller,
          onDetect: (capture) async {
            if (_isProcessing) return;

            final List<Barcode> barcodes = capture.barcodes;

            if (barcodes.isNotEmpty) {
              final Barcode firstCode = barcodes.first;
              if (result?.rawValue != firstCode.rawValue) {
                // CORRECCION: Envolvemos todo en un Try-Catch global para evitar que la app muera silenciosamente
                try {
                  setState(() {
                    result = firstCode;
                    _isProcessing = true;
                  });

                  controller.stop();

                  if (firstCode.rawValue?.contains("cp.semar.gob.mx") ?? false) {
                    print("Rutina de redireccionamiento a url");
                    _restartScanner();
                  } else {
                    // CORRECCION: Si _decode falla, el catch de abajo lo atrapa y resetea el scanner
                    tokenAccess access = await _decode(firstCode);

                    if (!validaJWT(access)) {
                      Fluttertoast.showToast(
                        msg: "Error de claves invalidas!",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.CENTER,
                        timeInSecForIosWeb: 3,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                      _restartScanner();
                    } else {
                      await getSistema(access, firstCode.rawValue);
                    }
                  }
                } catch (e) {
                  // CORRECCION: Manejo de error global en el escaneo
                  print("Error general en escaneo: $e");
                  Fluttertoast.showToast(
                      msg: "Error al procesar el código. Intente nuevamente.",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.CENTER,
                      textColor: Colors.white,
                      backgroundColor: Colors.red);
                  _restartScanner();
                }
              }
            }
          },
        ),
        CustomPaint(
          painter: QrScannerOverlay(
            borderColor: Color(0xFF9F2241),
            borderWidth: 0,
            borderLength: 0,
            borderRadius: 0,
            cutOutSize: scanArea,
          ),
          child: Container(),
        ),
      ],
    );
  }

  void _restartScanner() {
    if (mounted) {
      // CORRECCION: Pequeño delay para asegurar que la UI esté lista antes de reactivar
      Future.delayed(Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _isProcessing = false;
            result = null; // Limpiamos el resultado anterior para permitir re-escanear el mismo
          });
          controller.start();
        }
      });
    }
  }

  bool validaJWT(tokenAccess jwt) {
    if (jwt.jwt == null ||
        jwt.sigem == null ||
        jwt.sicapam == null ||
        jwt.jwt?.indexOf("null") == 0 ||
        jwt.sigem?.indexOf("null") == 0 ||
        jwt.sicapam?.indexOf("null") == 0) {
      Fluttertoast.showToast(
          msg: "No se puede conectar con el servidor!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 3,
          textColor: Colors.white,
          fontSize: 16.0);
      return false;
    }
    return true;
  }

  Future<void> getSistema(tokenAccess jwt, String? result) async {
    String url;
    String IdOS = "";
    print(">>>getSistema");

    try { // CORRECCION: Try-catch para decodificación base64
      if (result != null) {
        print(">>> Result QR : $result");
        String _idB64 = result.split('-')[0];
        print(">>> Indice Sistema : " + _idB64 + "=");

        List<int> aDatos = base64Url.decode("${_idB64}_");
        print(">>> ID Sistema : ${utf8.decode(aDatos)}");
        IdOS = utf8.decode(aDatos);
      } else {
        throw Exception("Código QR Nulo");
      }

      if (IdOS.indexOf(_SICAPAM) == 0) {
        print("Entrando a SICAPAM >>>>>");
        final url = "${jwt.domain}${jwt.sicapam}?tkn=$result";
        print("Contenido del url:----");
        print(url);
        await getSicapam(url, jwt.jwt);
      } else if (IdOS.indexOf(_SIGEM) == 0) {
        print("Entrando a SIGEM >>>>>");
        url = "${jwt.domain}${jwt.sigem}?tkn=$result";
        await getSigem(url, jwt.jwt);
      } else {
        Fluttertoast.showToast(
            msg: "Código QR no reconocido para este sistema",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 3,
            textColor: Colors.white,
            fontSize: 16.0);
        _restartScanner();
      }
    } catch (e) {
      print("Error en getSistema: $e");
      Fluttertoast.showToast(
          msg: "Error leyendo el formato del QR",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          textColor: Colors.white);
      _restartScanner();
    }

    print(" >>>>>>>>>>>>>>>>>>>>>>>>> ");
    if(jwt.jwt != null) print(" acceso correcto : " + jwt.jwt!);
  }

  Future<String?> getSicapam(url, _jwt) async {
    // CORRECCION: Variable para saber si el dialogo está abierto y evitar cerrar la pantalla incorrecta
    bool dialogOpen = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        // CORRECCION: WillPopScope para evitar cierre accidental con botón físico atrás mientras carga
        return PopScope(
            canPop: false,
            child: Center(
              child: CircularPercentIndicator(
                animation: true,
                animationDuration: 100,
                radius: 150,
                lineWidth: 40,
                percent: 0.9,
                progressColor: Color(0xFF9F2241),
                backgroundColor: Color(0xFF9F2241),
                circularStrokeCap: CircularStrokeCap.round,
                center: const Text(
                  'Cargando...',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ));
      },
    );

    try {
      print("URI >>>>>> " + url);
      // CORRECCION: Agregado timeout de 10 segundos
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      print("Status code :::. " + response.statusCode.toString());

      if (dialogOpen && mounted) {
        Navigator.pop(context); // Cierra dialogo
        dialogOpen = false;
      }

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FormSicapam(DataSicapam.fromJson(data)),
          ),
        ).then((_) => _restartScanner()); // CORRECCION: Reinicia scanner al volver de la otra pantalla

        print("JSON-SICAPAM: " + "SICAPAM data : ${data.toString()}");
        return data.toString();
      } else {
        Fluttertoast.showToast(
          msg: "Error del servidor (${response.statusCode})",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 3,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        _restartScanner();
        return null;
      }
    } catch (error) {
      if (dialogOpen && mounted) {
        Navigator.pop(context); // Cierra dialogo en caso de error
      }
      if (mounted) {
        print("Error HTTP: $error"); // Para depuración
        Fluttertoast.showToast(
          msg: "No hay conexión o el tiempo expiró. Intenta de nuevo.",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 3,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
      _restartScanner();
      return null;
    }
  }

  Future<String?> getSigem(String url, _jwt) async {
    bool dialogOpen = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return PopScope(
            canPop: false,
            child: Center(
              child: CircularPercentIndicator(
                animation: true,
                radius: 150,
                lineWidth: 40,
                percent: 0.9,
                progressColor: Color(0xFF9F2241),
                backgroundColor: Color(0xFF9F2241),
                circularStrokeCap: CircularStrokeCap.round,
                center: const Text(
                  'Cargando...',
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
              ),
            ));
      },
    );
    try {
      print("URI >>>>>> $url");
      // CORRECCION: Timeout agregado
      final response = await http.get(Uri.parse(url), headers: {
        HttpHeaders.authorizationHeader: _jwt!,
      }).timeout(Duration(seconds: 10));

      print("Status code :::. ${response.statusCode}");

      if (dialogOpen && mounted) {
        Navigator.pop(context); // Cierra dialogo
        dialogOpen = false;
      }

      if (response.statusCode == 200) {
        final dataS = jsonDecode(utf8.decode(response.bodyBytes));
        DataSigem _obj = DataSigem.fromJson(dataS);
        print(" DataFolio: >>>> ${_obj.expediente.licencia.cFolio}");

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FormSigem(DataSigem.fromJson(dataS))),
        ).then((_) => _restartScanner()); // CORRECCION: Reiniciar al volver

        print("JSON-SIGEM: Sigem data : ${dataS.toString()}");
        return dataS.toString();
      } else {
        Fluttertoast.showToast(
          msg: "Error del servidor (${response.statusCode})",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 3,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        _restartScanner();
        return null;
      }
    } catch (error) {
      if (dialogOpen && mounted) {
        Navigator.pop(context); // Cierra dialogo
      }
      if (mounted) {
        Fluttertoast.showToast(
          msg: "No hay conexión o el tiempo expiró.",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          timeInSecForIosWeb: 3,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
      _restartScanner();
      return null;
    }
  }

  Future<tokenAccess> _decode(Barcode? result) async {
    try {
      // CORRECCION: Timeout agregado al login/token
      final response = await http.post(
        Uri.parse('https://cp.semar.gob.mx/cp/Sigem/service/jwt/qrRequest'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'usr': 'appuser',
          'pwd': '%M4rin4#',
        }),
      ).timeout(Duration(seconds: 10));

      print("Datos::");
      print(response.body);
      return tokenAccess.fromJson(jsonDecode(response.body));
    } catch (e) {
      print("Error en _decode: $e");
      rethrow; // Esto ahora es atrapado por el try-catch en onDetect
    }
  }
}

class QrScannerOverlay extends CustomPainter {
  // ... (Esta clase no requería cambios, se deja igual por limpieza)
  final Color borderColor;
  final double borderWidth;
  final double borderLength;
  final double borderRadius;
  final double cutOutSize;

  QrScannerOverlay({
    required this.borderColor,
    required this.borderWidth,
    required this.borderLength,
    required this.borderRadius,
    required this.cutOutSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;
    final double cutOutSize = this.cutOutSize.clamp(0.0, width * 0.8);

    final Paint backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.5);

    final Paint borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    canvas.drawRect(Rect.fromLTRB(0, 0, width, height), backgroundPaint);

    final double left = (width - cutOutSize) / 2;
    final double top = (height - cutOutSize) / 2;
    final double right = left + cutOutSize;
    final double bottom = top + cutOutSize;

    final Path cutOutPath = Path()
      ..moveTo(left, top + borderRadius)
      ..quadraticBezierTo(left, top, left + borderRadius, top)
      ..lineTo(right - borderRadius, top)
      ..quadraticBezierTo(right, top, right, top + borderRadius)
      ..lineTo(right, bottom - borderRadius)
      ..quadraticBezierTo(right, bottom, right - borderRadius, bottom)
      ..lineTo(left + borderRadius, bottom)
      ..quadraticBezierTo(left, bottom, left, bottom - borderRadius)
      ..close();

    canvas.drawPath(cutOutPath, Paint()..blendMode = BlendMode.clear);

    canvas.drawLine(
      Offset(left, top + borderLength),
      Offset(left, top + borderRadius),
      borderPaint,
    );
    canvas.drawLine(
      Offset(left + borderRadius, top),
      Offset(left + borderLength, top),
      borderPaint,
    );

    canvas.drawLine(
      Offset(right - borderLength, top),
      Offset(right - borderRadius, top),
      borderPaint,
    );
    canvas.drawLine(
      Offset(right, top + borderRadius),
      Offset(right, top + borderLength),
      borderPaint,
    );

    canvas.drawLine(
      Offset(right, bottom - borderLength),
      Offset(right, bottom - borderRadius),
      borderPaint,
    );
    canvas.drawLine(
      Offset(right - borderRadius, bottom),
      Offset(right - borderLength, bottom),
      borderPaint,
    );

    canvas.drawLine(
      Offset(left + borderLength, bottom),
      Offset(left + borderRadius, bottom),
      borderPaint,
    );
    canvas.drawLine(
      Offset(left, bottom - borderRadius),
      Offset(left, bottom - borderLength),
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}