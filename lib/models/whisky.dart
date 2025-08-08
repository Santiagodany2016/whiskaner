class Whisky {
  // Campos principales del CSV
  final String idWhisky;
  final String whisky;
  final String globalRating;
  final String whiskyClass;
  final String country;
  final String type;
  final String distillery;
  final String region;
  final String distilleryFounded;
  final String abv;
  final String productionYear;
  final String price;
  final String distillationMethod;
  final String barrelType;
  final String agingTime;
  final String tastingNotes;
  final String flavorProfile;
  final String finish;
  final String nose;
  final String palate;
  final String officialLink;
  final String aiReview;
  final String availability;
  final String recommendedPairing;

  Whisky({
    required this.idWhisky,
    required this.whisky,
    required this.globalRating,
    required this.whiskyClass,
    required this.country,
    required this.type,
    required this.distillery,
    required this.region,
    required this.distilleryFounded,
    required this.abv,
    required this.productionYear,
    required this.price,
    required this.distillationMethod,
    required this.barrelType,
    required this.agingTime,
    required this.tastingNotes,
    required this.flavorProfile,
    required this.finish,
    required this.nose,
    required this.palate,
    required this.officialLink,
    required this.aiReview,
    required this.availability,
    required this.recommendedPairing,
  });

  // Constructor desde CSV con manejo seguro de índices
  Whisky.fromCsv(List<dynamic> row)
      : idWhisky = _safeGetString(row, 0),
        whisky = _safeGetString(row, 1),
        globalRating = _safeGetString(row, 2),
        whiskyClass = _safeGetString(row, 3),
        country = _safeGetString(row, 4),
        type = _safeGetString(row, 5),
        distillery = _safeGetString(row, 6),
        region = _safeGetString(row, 7),
        distilleryFounded = _safeGetString(row, 8),
        abv = _safeGetString(row, 9),
        productionYear = _safeGetString(row, 10),
        price = _safeGetString(row, 11),
        distillationMethod = _safeGetString(row, 12),
        barrelType = _safeGetString(row, 13),
        agingTime = _safeGetString(row, 14),
        tastingNotes = _safeGetString(row, 15),
        flavorProfile = _safeGetString(row, 16),
        finish = _safeGetString(row, 17),
        nose = _safeGetString(row, 18),
        palate = _safeGetString(row, 19),
        officialLink = _safeGetString(row, 20),
        aiReview = _safeGetString(row, 21),
        availability = _safeGetString(row, 22),
        recommendedPairing = _safeGetString(row, 23);

  // Método auxiliar para obtener strings de forma segura
  static String _safeGetString(List<dynamic> row, int index) {
    if (index < row.length && row[index] != null) {
      return row[index].toString().trim();
    }
    return '';
  }

  // Constructor desde JSON (para datos de OpenAI)
  Whisky.fromJson(Map<String, dynamic> json)
      : idWhisky = json['id_whisky']?.toString() ?? '',
        whisky = json['whisky']?.toString() ?? '',
        globalRating = json['global_rating']?.toString() ?? '',
        whiskyClass = json['class']?.toString() ?? '',
        country = json['country']?.toString() ?? '',
        type = json['type']?.toString() ?? '',
        distillery = json['distillery']?.toString() ?? '',
        region = json['region']?.toString() ?? '',
        distilleryFounded = json['distillery_founded']?.toString() ?? '',
        abv = json['abv']?.toString() ?? '',
        productionYear = json['production_year']?.toString() ?? '',
        price = json['price']?.toString() ?? '',
        distillationMethod = json['distillation_method']?.toString() ?? '',
        barrelType = json['barrel_type']?.toString() ?? '',
        agingTime = json['aging_time']?.toString() ?? '',
        tastingNotes = json['tasting_notes']?.toString() ?? '',
        flavorProfile = json['flavor_profile']?.toString() ?? '',
        finish = json['finish']?.toString() ?? '',
        nose = json['nose']?.toString() ?? '',
        palate = json['palate']?.toString() ?? '',
        officialLink = json['official_link']?.toString() ?? '',
        aiReview = json['ai_review']?.toString() ?? '',
        availability = json['availability']?.toString() ?? '',
        recommendedPairing = json['recommended_pairing']?.toString() ?? '';

  // Convertir a Map para la base de datos
  Map<String, dynamic> toMap() {
    return {
      'id_whisky': idWhisky,
      'whisky': whisky,
      'global_rating': globalRating,
      'class': whiskyClass,
      'country': country,
      'type': type,
      'distillery': distillery,
      'region': region,
      'distillery_founded': distilleryFounded,
      'abv': abv,
      'production_year': productionYear,
      'price': price,
      'distillation_method': distillationMethod,
      'barrel_type': barrelType,
      'aging_time': agingTime,
      'tasting_notes': tastingNotes,
      'flavor_profile': flavorProfile,
      'finish': finish,
      'nose': nose,
      'palate': palate,
      'official_link': officialLink,
      'ai_review': aiReview,
      'availability': availability,
      'recommended_pairing': recommendedPairing,
    };
  }

  // Convertir a JSON para enviar a OpenAI
  Map<String, dynamic> toJson() => toMap();

  // Método para verificar si el whisky tiene datos completos
  bool get isComplete {
    return whisky.isNotEmpty &&
        distillery.isNotEmpty &&
        region.isNotEmpty &&
        tastingNotes.isNotEmpty &&
        flavorProfile.isNotEmpty;
  }

  // Método para obtener campos faltantes
  List<String> get missingFields {
    List<String> missing = [];

    if (whisky.isEmpty) missing.add('whisky');
    if (globalRating.isEmpty) missing.add('global_rating');
    if (whiskyClass.isEmpty) missing.add('class');
    if (country.isEmpty) missing.add('country');
    if (type.isEmpty) missing.add('type');
    if (distillery.isEmpty) missing.add('distillery');
    if (region.isEmpty) missing.add('region');
    if (distilleryFounded.isEmpty) missing.add('distillery_founded');
    if (abv.isEmpty) missing.add('abv');
    if (productionYear.isEmpty) missing.add('production_year');
    if (price.isEmpty) missing.add('price');
    if (distillationMethod.isEmpty) missing.add('distillation_method');
    if (barrelType.isEmpty) missing.add('barrel_type');
    if (agingTime.isEmpty) missing.add('aging_time');
    if (tastingNotes.isEmpty) missing.add('tasting_notes');
    if (flavorProfile.isEmpty) missing.add('flavor_profile');
    if (finish.isEmpty) missing.add('finish');
    if (nose.isEmpty) missing.add('nose');
    if (palate.isEmpty) missing.add('palate');
    if (officialLink.isEmpty) missing.add('official_link');
    if (aiReview.isEmpty) missing.add('ai_review');
    if (availability.isEmpty) missing.add('availability');
    if (recommendedPairing.isEmpty) missing.add('recommended_pairing');

    return missing;
  }

  // Crear una copia con campos actualizados
  Whisky copyWith({
    String? idWhisky,
    String? whisky,
    String? globalRating,
    String? whiskyClass,
    String? country,
    String? type,
    String? distillery,
    String? region,
    String? distilleryFounded,
    String? abv,
    String? productionYear,
    String? price,
    String? distillationMethod,
    String? barrelType,
    String? agingTime,
    String? tastingNotes,
    String? flavorProfile,
    String? finish,
    String? nose,
    String? palate,
    String? officialLink,
    String? aiReview,
    String? availability,
    String? recommendedPairing,
  }) {
    return Whisky(
      idWhisky: idWhisky ?? this.idWhisky,
      whisky: whisky ?? this.whisky,
      globalRating: globalRating ?? this.globalRating,
      whiskyClass: whiskyClass ?? this.whiskyClass,
      country: country ?? this.country,
      type: type ?? this.type,
      distillery: distillery ?? this.distillery,
      region: region ?? this.region,
      distilleryFounded: distilleryFounded ?? this.distilleryFounded,
      abv: abv ?? this.abv,
      productionYear: productionYear ?? this.productionYear,
      price: price ?? this.price,
      distillationMethod: distillationMethod ?? this.distillationMethod,
      barrelType: barrelType ?? this.barrelType,
      agingTime: agingTime ?? this.agingTime,
      tastingNotes: tastingNotes ?? this.tastingNotes,
      flavorProfile: flavorProfile ?? this.flavorProfile,
      finish: finish ?? this.finish,
      nose: nose ?? this.nose,
      palate: palate ?? this.palate,
      officialLink: officialLink ?? this.officialLink,
      aiReview: aiReview ?? this.aiReview,
      availability: availability ?? this.availability,
      recommendedPairing: recommendedPairing ?? this.recommendedPairing,
    );
  }

  @override
  String toString() {
    return 'Whisky(whisky: $whisky, distillery: $distillery, region: $region, rating: $globalRating)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Whisky &&
        other.whisky == whisky &&
        other.distillery == distillery;
  }

  @override
  int get hashCode => whisky.hashCode ^ distillery.hashCode;
}
