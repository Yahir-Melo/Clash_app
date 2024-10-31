import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:clash_app/providers/bases_provider.dart';
import 'package:vibration/vibration.dart';

import '../database/db_information.dart';
class BasesScreen extends StatefulWidget {
  const BasesScreen({super.key});

  @override
  State<BasesScreen> createState() => _BasesScreenState();
}

class _BasesScreenState extends State<BasesScreen> {
  bool _showRightColumn = true; // Controla si la columna derecha se muestra o no

  @override
  void initState() {
    super.initState();
    final basesProvider = Provider.of<BasesProvider>(context, listen: false);
    basesProvider.loadBases(); // Carga las bases solo una vez cuando la pantalla se inicializa
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(0, 52, 52, 52),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: IconButton(
              icon: Icon(
                _showRightColumn ? Icons.houseboat_rounded : Icons.houseboat_outlined,
                size: 35,
                color: const Color.fromARGB(255, 210, 210, 210),
              ),
              onPressed: () {
                setState(() {
                  _showRightColumn = !_showRightColumn; // Cambia la visibilidad de la columna derecha
                });
              },
            ),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(0, 166, 166, 165),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // El contenedor de la izquierda debe estar envuelto en Expanded para que tome todo el espacio
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 350), // Duración de la animación
              curve: Curves.easeInOut, // Tipo de animación
              // Elimina la propiedad width para dejar que el Expanded maneje el tamaño
              child: Consumer<BasesProvider>(
                builder: (context, basesProvider, child) {
                  if (basesProvider.isLoading) {
                    // Mostrar un indicador de carga mientras los datos se obtienen
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (basesProvider.bases.isEmpty) {
                    // Si no hay datos disponibles, mostrar un mensaje
                    return const Center(child: Text('No hay bases disponibles'));
                  }

                  return ListView.builder(
                    physics: const ScrollPhysics(parent: BouncingScrollPhysics()),
                    reverse: true,
                    itemBuilder: (BuildContext context, int index) {
                      final base = basesProvider.bases[index];

                      return GestureDetector(
                        onTap: () {
                          context.push('/item/$index');
                        },
                        child: BaseContainer(
                          vecesCopiado: base.vecesCopiado,
                          imageUrl: base.linkBase,
                          indexBase: ((basesProvider.bases.length) - index - 1) + 1,
                        ),
                      );
                    },
                    itemCount: basesProvider.bases.length,
                  );
                },
              ),
            ),
          ),
          
          // Columna de la derecha con botones, que puede ocultarse
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: _showRightColumn
                ? MediaQuery.of(context).size.width * 0.20 // 20% del ancho cuando está visible
                : 0, // 0 ancho cuando está oculta
            child: Visibility(
              visible: _showRightColumn,
              child: Container(
                alignment: Alignment.centerRight, // Alinea todos los items a la derecha
                child: ListView.builder(
                  itemCount: botonesAyuntamiento.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            print("Botón ${index + 1} presionado");
                          },
                          child: BotonAyuntamiento(
                            linkImagen: botonesAyuntamiento[index],
                          ),
                        ),
                        const SizedBox(height: 7), // Espaciado entre los botones
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}




// Clase para los botones en la columna derecha
class BotonAyuntamiento extends StatelessWidget {
  final String linkImagen;
  const BotonAyuntamiento({super.key, required this.linkImagen});

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      child: Container(
        
        decoration: BoxDecoration(
          // Ajustar el tamaño de la imagen con `BoxFit`
          image: DecorationImage(
            image: AssetImage(linkImagen),
            fit: BoxFit.scaleDown, // La imagen se ajusta sin recortarse, puedes usar scaleDown también
          ),
          color: const Color.fromARGB(100, 72, 72, 72),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
        ),
        width: 90,
        height: 70,
      ),
    );
  }
}



class BaseContainer extends StatefulWidget {
  final int indexBase;
  final String imageUrl;
  final int vecesCopiado;

  const BaseContainer({
    super.key,
    required this.imageUrl,
    required this.indexBase,
    required this.vecesCopiado,
  });

  @override
  _BaseContainerState createState() => _BaseContainerState();
}

class _BaseContainerState extends State<BaseContainer>

    with SingleTickerProviderStateMixin {
    late AnimationController _animationController;

  @override
 void initState() {
  super.initState();
  _animationController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300)
  );

  _animationController.addStatusListener((status) 
 {
    if (status == AnimationStatus.completed) 
 {
      _animationController.stop(); // Detener la animación al finalizar
    } else if (status == AnimationStatus.dismissed) {
      _animationController.stop(); // Detener la animación al volver al inicio
    }
  });
}

void _toggleAnimation() {
  if (_animationController.isDismissed) { 
     Vibration.vibrate(
      duration: 500,
      amplitude: 180,
    
      
      );
    _animationController.forward();  // Iniciar la animación hacia adelante
  } else if (_animationController.isCompleted) {
    _animationController.reverse(); // Revertir la animación si está completada
  }
}




 @override
Widget build(BuildContext context) {
  // Usamos MediaQuery para obtener el ancho y alto de la pantalla
  final screenWidth = MediaQuery.of(context).size.width;
  // final screenHeight = MediaQuery.of(context).size.height;

  return ZoomIn(
    child: Stack(
      children: [
        Container(
           height: 250, // Ocupa toda la altura disponible de la pantalla
          width: screenWidth,   // Ocupa todo el ancho disponible de la pantalla
          margin: const EdgeInsets.only(
            bottom: 25,
            right: 20,
            left: 13,
          ),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(218, 0, 0, 0).withOpacity(0.6),
                spreadRadius: 2,
                blurRadius: 3,
                blurStyle: BlurStyle.solid,
                offset: const Offset(6, 10),
              ),
            ],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              style: BorderStyle.none,
              color: const Color.fromARGB(255, 161, 139, 69).withOpacity(0.8),
              width: 1,
            ),
            image: DecorationImage(
              image: NetworkImage(widget.imageUrl),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                const Color.fromARGB(255, 0, 0, 0).withOpacity(0.37),
                BlendMode.darken,
              ),
            ),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 120, 9, 118).withOpacity(0.5),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Text(
                '${widget.indexBase}',
                style: const TextStyle(
                  color: Color.fromARGB(255, 219, 219, 219),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
          Padding(
            padding: const EdgeInsets.only(top: 9),
            child: Spin(
              duration: const Duration(milliseconds: 700),
              delay: const Duration(milliseconds: 400),
              child: ElevatedButton(
                style: ButtonStyle(
                  overlayColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 227, 169, 8)),
                  shape: WidgetStateProperty.all<CircleBorder>(
                    const CircleBorder(),
                  ),
                  backgroundColor: WidgetStateProperty.all<Color>(
                    const Color.fromARGB(122, 0, 0, 0),
                  ),
                ),
                onPressed: (){
                  // Vibration.hasVibrator();
                   
                    _toggleAnimation();
                   
                    

                } ,
                child: Lottie.asset(
                  'assets/animation/Favorite.json',
                  controller: _animationController,
                  height: 40,
                  width: 40,
                  onLoaded: (composition) {
                    _animationController.duration = composition.duration;
                  },
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 223, left: 28),
            child: Icon(
              CupertinoIcons.doc_circle,
              color: Color.fromARGB(187, 87, 13, 86),
              size: 24.0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 226, left: 58),
            child: Text(
              '${widget.vecesCopiado}',
              style: GoogleFonts.robotoFlex(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(236, 207, 207, 207),
              ),
            ),
          ),
        ],
      ),
    );
  }
}






class DetailsBaseScreen extends StatelessWidget {
  final int index;

  const DetailsBaseScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {

    final basesProvider = Provider.of<BasesProvider>(context, listen: false);
    final base = basesProvider.bases[index];
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Item ${base.linkBase} Details'),
        backgroundColor: const Color(0xFFdcccc0),
      ),
      body: Center(
        child: Image.network(base.linkBase),
      ),
    );
  }
}