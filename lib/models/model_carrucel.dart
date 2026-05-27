class carrucel{
  final id;
  final String image;

  const carrucel({
    required this.id,
    required this.image,
  });

  factory carrucel.fromJson(Map<String,dynamic> json)=> carrucel(
    id: json["id"],
    image: json["image"],
  );

  Map<String,dynamic> toJson()=> {
    "id": id,
    "image": image,
  };

  carrucel copy()=> carrucel(
    id: id,
    image: image,
  );
}