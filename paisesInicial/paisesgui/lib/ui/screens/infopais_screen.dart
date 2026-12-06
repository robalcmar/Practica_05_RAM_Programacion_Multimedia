import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';

class InfoPaisScreen extends StatefulWidget {
  const InfoPaisScreen({
    super.key,
    required this.nombrePais,
    required this.urlBase,
  });

  final String nombrePais;
  final String urlBase;

  @override
  State<InfoPaisScreen> createState() => _InfoPaisScreenState();
}

class _InfoPaisScreenState extends State<InfoPaisScreen> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  bool _mostrandoDetalle = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nombrePais),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_mostrandoDetalle) {
              _navigatorKey.currentState!.pop();
            } else {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: Navigator(
        key: _navigatorKey,
        onGenerateRoute: (settings) {
          return MaterialPageRoute(
            builder: (context) => InfoPaisGeneral(
              nombrePais: widget.nombrePais,
              urlBase: widget.urlBase,
            ),
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _mostrandoDetalle ? 1 : 0,
        onDestinationSelected: (indice) async {
          if (indice == 0 && _mostrandoDetalle) {
            _navigatorKey.currentState!.pop();
            return;
          }
          if (indice == 1 && !_mostrandoDetalle) {
            setState(() => _mostrandoDetalle = true);
            await _navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => InfoPaisDetalle(
                  nombrePais: widget.nombrePais,
                  urlBase: widget.urlBase,
                ),
              ),
            );
            if (mounted) {
              setState(() => _mostrandoDetalle = false);
            }
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Información General',
          ),
          NavigationDestination(
            icon: Icon(Icons.wb_sunny_outlined),
            selectedIcon: Icon(Icons.wb_sunny),
            label: 'Información Detallada',
          ),
        ],
      ),
    );
  }
}
