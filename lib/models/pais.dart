class Pais {
  final String nombre;
  final String nombreOficial;
  final String capital;
  final String banderaUrl;
  final String banderaEmoji;
  final String codigo;
  final String region;
  final int poblacion;

  Pais({
    required this.nombre,
    required this.nombreOficial,
    required this.capital,
    required this.banderaUrl,
    required this.banderaEmoji,
    required this.codigo,
    required this.region,
    required this.poblacion,
  });

  factory Pais.fromJson(Map<String, dynamic> json) {
    // Soporte para formato v5 del ejemplo (names, capitals, flag, codes)
    if (json['names'] is Map || json['capitals'] is List || json['flag'] is Map) {
      final names = json['names'] is Map ? json['names'] as Map : const {};
      final flag = json['flag'] is Map ? json['flag'] as Map : const {};
      final codes = json['codes'] is Map ? json['codes'] as Map : const {};
      final List capitales =
          json['capitals'] is List ? json['capitals'] as List : const [];

      String capitalTexto = 'Sin capital';
      if (capitales.isNotEmpty) {
        final primera = capitales.first;
        if (primera is Map && primera['name'] != null) {
          capitalTexto = primera['name'].toString();
        } else {
          capitalTexto = primera.toString();
        }
      }

      return Pais(
        nombre: (names['common'] ?? 'Sin nombre').toString(),
        nombreOficial: (names['official'] ?? names['common'] ?? 'Sin nombre')
            .toString(),
        capital: capitalTexto,
        banderaUrl: (flag['url_png'] ?? flag['url_svg'] ?? '').toString(),
        banderaEmoji: (flag['emoji'] ?? '🏳️').toString(),
        codigo: (codes['alpha_2'] ?? codes['alpha_3'] ?? '').toString(),
        region: (json['region'] ?? 'Sin región').toString(),
        poblacion: (json['population'] as num?)?.toInt() ?? 0,
      );
    }

    // Respaldo por si algún endpoint responde con estructura v3.1
    final name = json['name'] is Map ? json['name'] as Map : const {};
    final flags = json['flags'] is Map ? json['flags'] as Map : const {};
    final List capitalList =
        json['capital'] is List ? json['capital'] as List : const [];

    return Pais(
      nombre: (name['common'] ?? 'Sin nombre').toString(),
      nombreOficial: (name['official'] ?? name['common'] ?? 'Sin nombre')
          .toString(),
      capital: capitalList.isNotEmpty ? capitalList.first.toString() : 'Sin capital',
      banderaUrl: (flags['png'] ?? flags['svg'] ?? '').toString(),
      banderaEmoji: '🏳️',
      codigo: (json['cca2'] ?? json['cca3'] ?? '').toString(),
      region: (json['region'] ?? 'Sin región').toString(),
      poblacion: (json['population'] as num?)?.toInt() ?? 0,
    );
  }
}