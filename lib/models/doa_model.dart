class Doa {
  int? id;
  String judul;
  String arab;
  String latin;
  String arti;
  int favorite;

  Doa({
    this.id,
    required this.judul,
    required this.arab,
    required this.latin,
    required this.arti,
    this.favorite = 0,
  });

  // Convert Object -> Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'arab': arab,
      'latin': latin,
      'arti': arti,
      'favorite': favorite,
    };
  }

  // Convert Map -> Object
  factory Doa.fromMap(Map<String, dynamic> map) {
    return Doa(
      id: map['id'],
      judul: map['judul'],
      arab: map['arab'],
      latin: map['latin'],
      arti: map['arti'],
      favorite: map['favorite'],
    );
  }
}