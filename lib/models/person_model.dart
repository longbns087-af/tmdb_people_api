class Person {
  final int id;
  final String name;
  final String? profilePath;
  final double popularity;
  final String? knownForDepartment;
  final List<KnownFor> knownFor;

  Person({
    required this.id,
    required this.name,
    this.profilePath,
    required this.popularity,
    this.knownForDepartment,
    required this.knownFor,
  });

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      profilePath: json['profile_path'],
      popularity: (json['popularity'] ?? 0).toDouble(),
      knownForDepartment: json['known_for_department'],
      knownFor: (json['known_for'] as List<dynamic>? ?? [])
          .map((e) => KnownFor.fromJson(e))
          .toList(),
    );
  }
}

class KnownFor {
  final int id;
  final String? title;
  final String? name;
  final String? posterPath;
  final String mediaType;
  final String? overview;
  final double? voteAverage;

  KnownFor({
    required this.id,
    this.title,
    this.name,
    this.posterPath,
    required this.mediaType,
    this.overview,
    this.voteAverage,
  });

  String get displayTitle => title ?? name ?? 'Unknown';

  factory KnownFor.fromJson(Map<String, dynamic> json) {
    return KnownFor(
      id: json['id'] ?? 0,
      title: json['title'],
      name: json['name'],
      posterPath: json['poster_path'],
      mediaType: json['media_type'] ?? '',
      overview: json['overview'],
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
    );
  }
}

class PopularPeopleResponse {
  final int page;
  final List<Person> results;
  final int totalPages;
  final int totalResults;

  PopularPeopleResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory PopularPeopleResponse.fromJson(Map<String, dynamic> json) {
    return PopularPeopleResponse(
      page: json['page'] ?? 1,
      results: (json['results'] as List<dynamic>? ?? [])
          .map((e) => Person.fromJson(e))
          .toList(),
      totalPages: json['total_pages'] ?? 1,
      totalResults: json['total_results'] ?? 0,
    );
  }
}
