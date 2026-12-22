import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pais.dart';

class PaisService {
  final String apiKey = 'rc_live_c399889bd8b74aab9791f74655817d26';
  final String url = 'https://api.restcountries.com/countries/v5?limit=25';

  static const int limitePaises = 25;

  static const Set<String> _codigosLatam = {
    'AR', 'BO', 'BR', 'CL', 'CO', 'CR', 'CU', 'DO', 'EC', 'SV',
    'GT', 'HT', 'HN', 'MX', 'NI', 'PA', 'PY', 'PE', 'UY', 'VE',
  };

  Future<List<Pais>> listarPaises({String? filtroNombre}) async {
    try {
      final respuesta = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Accept': 'application/json',
        },
      );

      print('ESTADO: ${respuesta.statusCode}');

      if (respuesta.statusCode != 200) {
        throw Exception('Error ${respuesta.statusCode}: ${respuesta.body}');
      }

      final decoded = jsonDecode(respuesta.body);

      List<dynamic> datos = [];
      if (decoded is Map && decoded['data'] is Map) {
        final dataMap = decoded['data'] as Map;
        if (dataMap['objects'] is List) {
          datos = dataMap['objects'] as List;
        }
      } else if (decoded is List) {
        datos = decoded;
      } else if (decoded is Map) {
        final mensaje = decoded['message'] ?? decoded['error'] ?? decoded;
        throw Exception('Respuesta inesperada de la API: $mensaje');
      }

      final paises = <Pais>[];
      for (final item in datos) {
        if (item is Map) {
          final mapa = Map<String, dynamic>.from(item);
          final pais = Pais.fromJson(mapa);

          final codes = mapa['codes'] is Map ? mapa['codes'] as Map : const {};
          final codigo = (codes['alpha_2'] ?? mapa['cca2'] ?? pais.codigo)
              .toString()
              .toUpperCase();

          final esLatam = _codigosLatam.contains(codigo) ||
              pais.region.toLowerCase().contains('latin') ||
              pais.region.toLowerCase().contains('america');

          if (esLatam) {
            paises.add(pais);
          }
        }
      }

      if (filtroNombre != null && filtroNombre.trim().isNotEmpty) {
        final q = filtroNombre.trim().toLowerCase();
        paises.retainWhere(
          (p) =>
              p.nombre.toLowerCase().contains(q) ||
              p.nombreOficial.toLowerCase().contains(q) ||
              p.codigo.toLowerCase() == q,
        );
      }

      paises.sort((a, b) => a.nombre.compareTo(b.nombre));
      return paises.take(limitePaises).toList();
    } catch (e) {
      print('ERROR AL CONSULTAR PAÍSES: $e');
      rethrow;
    }
  }
}