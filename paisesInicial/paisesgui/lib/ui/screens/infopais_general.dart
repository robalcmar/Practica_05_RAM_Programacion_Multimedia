import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class InfoPaisGeneral extends StatelessWidget {
  InfoPaisGeneral({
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
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  pais.imagen ?? '',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 8, 15, 0),
                  child: Text(pais.nombre, style: const TextStyle(fontSize: 19)),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 0, 15, 8),
                  child: Text(
                    'Capital: ${pais.capital ?? ''}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 8, 15, 8),
                  child: Text(
                    pais.descripcion ?? '',
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 9),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
