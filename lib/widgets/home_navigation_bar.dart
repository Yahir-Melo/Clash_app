

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:go_router/go_router.dart';
import 'package:clash_app/screens/bases_screen.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return  AdvancedDrawer(
      // backdropColor:  ,
      drawer: const DrawerBuilder(),
      childDecoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: const BasesScreen(),
      backdrop: BackgroundBackdrop.createBackdrop(),
    );
      
  }
}


class DrawerBuilder extends StatelessWidget {
  const DrawerBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    
  return Drawer(
      backgroundColor: const Color.fromARGB(198, 15, 12, 9),
      child: Column(
        children: <Widget>[
          // Encabezado del Drawer
          
          // Opciones del Drawer
          const SizedBox(height: 70),
          ListTile(
            leading: const Icon(Icons.star, color: Colors.white),
            title: const Text('Favorite', style: TextStyle(color: Colors.white)),
            onTap: () {

              context.push('/Favorites');
              print('Precionao');

            },
          ),

          ListTile(
            leading: const Icon(Icons.settings, color: Colors.white),
            title: const Text('Configuración', style: TextStyle(color: Colors.white)),
            onTap: () {
              // Acción al seleccionar la opción
            },
          ),


          ListTile(
            leading: const Icon(Icons.info, color: Colors.white),
            title: const Text('Acerca de', style: TextStyle(color: Colors.white)),
            onTap: () {
              // Acción al seleccionar la opción
            },
          ),
        ],
      ),
    );
  }
}




class BackgroundBackdrop{
  static Widget createBackdrop(){
    return Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://pbs.twimg.com/media/GTuzo1IX0AAM9rf?format=jpg&name=4096x4096'), // Tu imagen de fondo
            fit: BoxFit.cover, // Asegura que la imagen cubra todo el fondo
          ),
        ));
  }
}




// class NavigationDrawer{
//   static Widget createNavigationBar(){
//     return NavigationBar(destinations: )
//   }
// }



