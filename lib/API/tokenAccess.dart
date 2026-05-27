class tokenAccess {
  String? jwt;
  String? domain;
  String? sigem;
  String? sicapam;
  String? msj;

  tokenAccess({this.jwt, this.domain, this.sigem, this.sicapam, this.msj});

  factory tokenAccess.fromJson(Map<String, dynamic> json){
    return tokenAccess (jwt: json['jwt'],domain: json['domain'],sigem: json['sigem'], sicapam  : json['sicapam'], msj  : json['msj']);
  }
}