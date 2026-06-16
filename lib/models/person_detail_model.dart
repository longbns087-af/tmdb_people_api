class PersonDetail {
  final int id;
  final String name;
  final String? biography;
  final String? birthday;
  final String? deathday;
  final String? placeOfBirth;
  final String? profilePath;
  final double popularity;
  final String? knownForDepartment;
  final int? gender;
  final String? homepage;
  final String? imdbId;
  final List<String> alsoKnownAs;

  PersonDetail({
    required this.id,
    required this.name,
    this.biography,
    this.birthday,
    this.deathday,
    this.placeOfBirth,
    this.profilePath,
    required this.popularity,
    this.knownForDepartment,
    this.gender,
    this.homepage,
    this.imdbId,
    required this.alsoKnownAs,
  });

  String get genderLabel {
    switch (gender) {
      case 1:
        return 'Female';
      case 2:
        return 'Male';
      case 3:
        return 'Non-binary';
      default:
        return 'Not specified';
    }
  }

  factory PersonDetail.fromJson(Map<String, dynamic> json) {
    return PersonDetail(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      biography: json['biography'],
      birthday: json['birthday'],
      deathday: json['deathday'],
      placeOfBirth: json['place_of_birth'],
      profilePath: json['profile_path'],
      popularity: (json['popularity'] ?? 0).toDouble(),
      knownForDepartment: json['known_for_department'],
      gender: json['gender'],
      homepage: json['homepage'],
      imdbId: json['imdb_id'],
      alsoKnownAs: List<String>.from(json['also_known_as'] ?? []),
    );
  }
}
