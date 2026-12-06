import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_screen.dart';

class PaisesScreen extends StatelessWidget {
  PaisesScreen({
    super.key,
    required this.nombreContinente,
    required String urlBase,
  }) : _repository = PaisesRepository(urlBase);

  final String nombreContinente;
  final PaisesRepository _repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nombreContinente)),
      body: FutureBuilder<List<Pais>>(
        future: _repository.getPaises(nombreContinente),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error al obtener los paises'));
          }
          return _creaListaPaises(context, snapshot.data ?? []);
        },
      ),
    );
  }

  Widget _creaListaPaises(BuildContext context, List<Pais> paises) {
    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (context, index) {
        final pais = paises[index];
        return PaisCard(
          imagen: pais.imagen ?? '',
          nombre: pais.nombre,
          alPulsar: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InfoPaisScreen(
                  nombrePais: pais.nombre,
                  urlBase: _repository.urlBase,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  const PaisCard({
    super.key,
    required this.imagen,
    required this.nombre,
    required this.alPulsar,
  });

  final String imagen;
  final String nombre;
  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: alPulsar,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Image.network(
              imagen,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 150,
            ),
            Positioned(
              left: 30,
              bottom: 30,
              child: Text(
                nombre,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
