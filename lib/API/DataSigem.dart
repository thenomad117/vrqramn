class DataSigem {
  final Expediente expediente;

  DataSigem({required this.expediente});

  factory DataSigem.fromJson(Map<String, dynamic> json) {
    return DataSigem(
      expediente: Expediente.fromJson(json["expediente"]?? ''),
    );
  }

  Map<String, dynamic> toJson() => {"expediente": expediente.toJson()};
}

class Expediente {
  final String apMaterno;
  final String apPaterno;
  final String curp;
  final String expediente;
  final String firma;
  final String foto;
  final Licencia licencia;
  final String nombre;
  final String rfc;

  Expediente({
    required this.apMaterno,
    required this.apPaterno,
    required this.curp,
    required this.expediente,
    required this.firma,
    required this.foto,
    required this.licencia,
    required this.nombre,
    required this.rfc,
  });

  factory Expediente.fromJson(Map<String, dynamic> json) {
    return Expediente(
      apMaterno: (json["apMaterno"] ?? '').trim(),
      apPaterno: (json["apPaterno"] ?? '').trim(),
      curp: (json["curp"] ?? '').trim(),
      expediente: (json["expediente"] ?? '').trim(),
      firma: (json["firma"] ?? '').trim(),
      foto: (json["foto"] ?? '').trim(),
      licencia: Licencia.fromJson(json["licencia"] ?? {}),
      nombre: (json["nombre"] ?? '').trim(),
      rfc: (json["rfc"] ?? '').trim(),

    );
  }

  Map<String, dynamic> toJson() => {
    "apMaterno": apMaterno,
    "apPaterno": apPaterno,
    "curp": curp,
    "expediente": expediente,
    "firma": firma,
    "foto": foto,
    "licencia": licencia.toJson(),
    "nombre": nombre,
    "rfc": rfc,

  };
}

class Licencia {
  final String dtFin;
  final String dtInicio;
  final String tsImpresion;
  final String cCategPadre;
  final String cCategoria;
  final String cFolio;
  final String cFundamento;
  final String cLicencia;
  final String cLugar;
  final String cFojaLibro;

  Licencia({
    required this.dtFin,
    required this.dtInicio,
    required this.tsImpresion,
    required this.cCategPadre,
    required this.cCategoria,
    required this.cFolio,
    required this.cFundamento,
    required this.cLicencia,
    required this.cLugar,
    required this.cFojaLibro,
  });

  factory Licencia.fromJson(Map<String, dynamic> json) {
    return Licencia(
      dtFin: (json["dtFin"] ?? '').trim(),
      dtInicio: (json["dtInicio"] ?? '').trim(),
      tsImpresion: (json["tsImpresion"] ?? '').trim(),
      cCategPadre: (json["cCategPadre"] ?? '').trim(),
      cCategoria: (json["cCategoria"] ?? '').trim(),
      cFolio: (json["cFolio"] ?? '').trim(),  // Si cFolio no es String, no se aplica trim
      cFundamento: (json["cFundamento"] ?? '').trim(),
      cLicencia: (json["cLicencia"] ?? '').trim(),
      cLugar: (json["cLugar"] ?? '').trim(),
      cFojaLibro: (json["cFojaLibro"] ?? '').trim(),
    );
  }

  Map<String, dynamic> toJson() => {
    "dtFin": dtFin,
    "dtInicio": dtInicio,
    "tsImpresion": tsImpresion,
    "cCategPadre": cCategPadre,
    "cCategoria": cCategoria,
    "cFolio": cFolio,
    "cFundamento": cFundamento,
    "cLicencia": cLicencia,
    "cLugar": cLugar,
    "cFojaLibro": cFojaLibro,
  };
}