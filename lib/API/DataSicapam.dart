class DataSicapam {
  String ICVEGESTORDOC;
  String inumsolicitud;
  String iejercicio;
  String cobses;
  String CNOMARCHIVO;
  String CCADENAORIGINAL;
  String ccadenafirmado;
  String ICONSECUTIVO;
  String CRFC;
  String cnomembarcacion;
  String icvevehiculo;
  String CNOMBIEN;
  String IIDBIEN;
  String cmodulo;
  String coficina;
  String dtregistro;
  String INUMARRIBO;
  String DTINICIO;
  String DTFIN;
  String cholograma;
  String CPERMISO;
  String CMATRICULA;
  String cservicio;
  String CNAVEGACION;
  String dtdescartado;
  String cetapa7;
  String cCampo1;
  String cCampo2;
  String cCampo3;
  String cCampo4;
  String cCampo5;
  String cCampo6;
  String cCampo7;
  String cCampo8;
  String cCampo9;
  String cCampo10;
  String cCampo11;
  String cCampo12;
  String cCampo13;
  String cCampo14;
  String cCampo15;
  String cCampo16;
  String cCampo17;
  String cCampo18;
  String cCampo19;
  String cCampo20;
  String cDocumentoDescartado;

  DataSicapam(
      this.ICVEGESTORDOC,
      this.inumsolicitud,
      this.iejercicio,
      this.cobses,
      this.CNOMARCHIVO,
      this.CCADENAORIGINAL,
      this.ccadenafirmado,
      this.ICONSECUTIVO,
      this.CRFC,
      this.cnomembarcacion,
      this.icvevehiculo,
      this.CNOMBIEN,
      this.IIDBIEN,
      this.cmodulo,
      this.coficina,
      this.dtregistro,
      this.INUMARRIBO,
      this.DTINICIO,
      this.DTFIN,
      this.cholograma,
      this.CPERMISO,
      this.CMATRICULA,
      this.cservicio,
      this.dtdescartado,
      this.CNAVEGACION,
      this.cetapa7,
      this.cCampo1,
      this.cCampo2,
      this.cCampo3,
      this.cCampo4,
      this.cCampo5,
      this.cCampo6,
      this.cCampo7,
      this.cCampo8,
      this.cCampo9,
      this.cCampo10,
      this.cCampo11,
      this.cCampo12,
      this.cCampo13,
      this.cCampo14,
      this.cCampo15,
      this.cCampo16,
      this.cCampo17,
      this.cCampo18,
      this.cCampo19,
      this.cCampo20,
      this.cDocumentoDescartado,
      );

  factory DataSicapam.fromJson(dynamic json) {
    if (json is List) {
      json = json.isNotEmpty ? json[0] : null;
    }

    return DataSicapam(
      (json?["ICVEGESTORDOC"] ?? '').trim(),
      (json?["INUMSOLICITUD"] ?? '').trim(),
      (json?["IEJERCICIO"] ?? '').trim(),
      (json?["COBSES"] ?? '').trim(),
      (json?["CNOMARCHIVO"] ?? '').trim(),
      (json?["CCADENAORIGINAL"] ?? '').trim(),
      (json?["CCADENAFIRMADO"] ?? '').trim(),
      (json?["ICONSECUTIVO"] ?? '').trim(),
      (json?["CRFC"] ?? '').trim(),
      (json?["CNOMEMBARCACION"] ?? '').trim(),
      (json?["ICVEVEHICULO"] ?? '').trim(),
      (json?["CNOMBIEN"] ?? '').trim(),
      (json?["IIDBIEN"] ?? '').trim(),
      (json?["CMODULO"] ?? '').trim(),
      (json?["COFICINA"] ?? '').trim(),
      (json?["DTREGISTRO"] ?? '').trim(),
      (json?["INUMARRIBO"] ?? '').trim(),
      (json?["DTINICIO"] ?? '').trim(),
      (json?["DTFIN"] ?? '').trim(),
      (json?["CHOLOGRAMA"] ?? '').trim(),
      (json?["CPERMISO"] ?? '').trim(),
      (json?["CMATRICULA"] ?? '').trim(),
      (json?["CSERVICIO"] ?? '').trim(),
      (json?["DTDESCARTADO"] ?? '').trim(),
      (json?["CNAVEGACION"] ?? '').trim(),
      (json?["CETAPA7"] ?? '').trim(),
      (json?["cCampo1"] ?? '').trim(),
      (json?["cCampo2"] ?? '').trim(),
      (json?["cCampo3"] ?? '').trim(),
      (json?["cCampo4"] ?? '').trim(),
      (json?["cCampo5"] ?? '').trim(),
      (json?["cCampo6"] ?? '').trim(),
      (json?["cCampo7"] ?? '').trim(),
      (json?["cCampo8"] ?? '').trim(),
      (json?["cCampo9"] ?? '').trim(),
      (json?["cCampo10"] ?? '').trim(),
      (json?["cCampo11"] ?? '').trim(),
      (json?["cCampo12"] ?? '').trim(),
      (json?["cCampo13"] ?? '').trim(),
      (json?["cCampo14"] ?? '').trim(),
      (json?["cCampo15"] ?? '').trim(),
      (json?["cCampo16"] ?? '').trim(),
      (json?["cCampo17"] ?? '').trim(),
      (json?["cCampo18"] ?? '').trim(),
      (json?["cCampo19"] ?? '').trim(),
      (json?["cCampo20"] ?? '').trim(),
      (json?["cDocumentoDescartado"] ?? '').trim(),
    );
  }
}