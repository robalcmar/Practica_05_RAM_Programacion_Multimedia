import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';

class InfoPaisDetalle extends StatelessWidget {
  InfoPaisDetalle({
    super.key,
    required this.nombrePais,
    required String urlBase,
  }) : _repository = PaisesRepository(urlBase);

  final String nombrePais;
  final PaisesRepository _repository;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Pais?>(
        future: _repository.infoPais(nombrePais),
        builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || snapshot.data == null) {
          return const Center(child: Text('Error al obtener la información del país'));
        }
        final pais = snapshot.data!;
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                MyWeatherInfo(
                  latitud: pais.latitud ?? 0,
                  longitud: pais.longitud ?? 0,
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      _fila('Población:', '${pais.poblacion}'),
                      _fila('Latitud:', '${pais.latitud}'),
                      _fila('Longitud:', '${pais.longitud}'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _fila(String etiqueta, String valor) {
    return Row(
      children: [
        Expanded(child: Text(etiqueta)),
        Expanded(child: Text(valor)),
      ],
    );
  }
}
