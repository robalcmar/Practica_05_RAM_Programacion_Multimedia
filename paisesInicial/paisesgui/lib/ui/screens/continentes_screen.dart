import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';

class ContinentesScreen extends StatelessWidget {
  ContinentesScreen({super.key, required String urlBase})
      : _repository = PaisesRepository(urlBase);

  final PaisesRepository _repository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Continente>>(
        future: _repository.getContinentes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error al obtener los continentes'));
          }
          final continentes = snapshot.data ?? [];
          return Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _creaListaContinentes(continentes, _repository.urlBase),
              ),
            ),
          );
        },
      ),
    );
  }
}

List<Widget> _creaListaContinentes(
  List<Continente> listaContinentes,
  String urlBase,
) {
  List<Widget> listaWidgets = [];
  for (Continente continente in listaContinentes) {
    listaWidgets.add(
      ContinenteRoundButton(
        nombre: continente.nombre,
        imagen: continente.imagen ?? '',
        urlBase: urlBase,
      ),
    );
    listaWidgets.add(const SizedBox(height: 20));
  }
  return listaWidgets;
}

class ContinenteRoundButton extends StatelessWidget {
  const ContinenteRoundButton({
    required this.imagen,
    required this.nombre,
    required this.urlBase,
    super.key,
  });

  final String imagen;
  final String nombre;
  final String urlBase;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaisesScreen(
              nombreContinente: nombre,
              urlBase: urlBase,
            ),
          ),
        );
      },
      child: CircleAvatar(
        radius: 110,
        backgroundImage: NetworkImage(imagen),
        child: Text(
          nombre,
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
