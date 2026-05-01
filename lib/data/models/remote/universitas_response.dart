class Universitas {
  final String name;
  final String domain;
  final String webPages;
  final String country;
  final String alphaTwoCode;
  final String stateProvince;

  Universitas({
    required this.name,
    required this.domain,
    required this.webPages,
    required this.country,
    required this.alphaTwoCode,
    required this.stateProvince,
  });

  factory Universitas.fromJson(Map<String, dynamic> json) {
    return Universitas(
      name: json['name'] ?? '',
      domain: json['domain'] ?? '',
      webPages: json['web_pages'] ?? '',
      country: json['country'] ?? '',
      alphaTwoCode: json['alpha_two_code'] ?? '',
      stateProvince: json['state-province'] ?? '',
    );
  }
}
