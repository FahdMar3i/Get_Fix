enum City {
  cairo,
  alexandria,
  giza,
  dakahlia,
  redSea,
  beheira,
  fayoum,
  gharbia,
  ismailia,
  monufia,
  minya,
  qalyubia,
  newValley,
  suez,
  aswan,
  assiut,
  beniSuef,
  portSaid,
  damietta,
  sharkia,
  southSinai,
  kafrElSheikh,
  matrouh,
  luxor,
  qena,
  northSinai,
  sohag;

  // Helper method to convert the enum to a human-readable title
  String get displayName {
    switch (this) {
      case City.cairo:
        return 'Cairo';
      case City.alexandria:
        return 'Alexandria';
      case City.giza:
        return 'Giza';
      case City.dakahlia:
        return 'Dakahlia';
      case City.redSea:
        return 'Red Sea';
      case City.beheira:
        return 'Beheira';
      case City.fayoum:
        return 'Fayoum';
      case City.gharbia:
        return 'Gharbia';
      case City.ismailia:
        return 'Ismailia';
      case City.monufia:
        return 'Monufia';
      case City.minya:
        return 'Minya';
      case City.qalyubia:
        return 'Qalyubia';
      case City.newValley:
        return 'New Valley';
      case City.suez:
        return 'Suez';
      case City.aswan:
        return 'Aswan';
      case City.assiut:
        return 'Assiut';
      case City.beniSuef:
        return 'Beni Suef';
      case City.portSaid:
        return 'Port Said';
      case City.damietta:
        return 'Damietta';
      case City.sharkia:
        return 'Sharkia';
      case City.southSinai:
        return 'South Sinai';
      case City.kafrElSheikh:
        return 'Kafr El Sheikh';
      case City.matrouh:
        return 'Matrouh';
      case City.luxor:
        return 'Luxor';
      case City.qena:
        return 'Qena';
      case City.northSinai:
        return 'North Sinai';
      case City.sohag:
        return 'Sohag';
    }
  }
}
