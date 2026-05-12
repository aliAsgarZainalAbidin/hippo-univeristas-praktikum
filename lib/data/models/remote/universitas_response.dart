class UniversitasResponse {
  final String? name;
  final List<String>? domains;
  final List<String>? webPages;
  final String? country;
  final String? alphaTwoCode;
  final String? stateProvince;

  UniversitasResponse({
    required this.name,
    required this.domains,
    required this.webPages,
    required this.country,
    required this.alphaTwoCode,
    required this.stateProvince,
  });

  factory UniversitasResponse.fromJson(Map<String, dynamic> json) {
    return UniversitasResponse(
      name: json['name'] ?? '',
      domains:
          (json['domains'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      webPages:
          (json['web_pages'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      country: json['country'] ?? '',
      alphaTwoCode: json['alpha_two_code'] ?? '',
      stateProvince: json['state-province'] ?? '',
    );
  }

  // factory UniversitasResponse.toEntity(UniversitasResponse response) {
  //   return Universitas(
  //     name: response.name,
  //     domains: response.domains,
  //     webPages: response.webPages,
  //     country: response.country,
  //     alphaTwoCode: response.alphaTwoCode,
  //     stateProvince: response.stateProvince,
  //   );
  // }
}
