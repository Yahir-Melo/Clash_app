// // ignore_for_file: use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
// import 'package:go_router/go_router.dart';

// class QRScanScreen extends StatefulWidget {
//   @override
//   _QRScanScreenState createState() => _QRScanScreenState();
// }

// class _QRScanScreenState extends State<QRScanScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Escanear QR'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () async {
//             await scanQRCodeWithCamera();
//           },
//           child: const Text('Escanear Código QR'),
//         ),
//       ),
//     );
//   }

//   final int  area = 1;

//   Future<void> scanQRCodeWithCamera() async {
//     try {
//       final qrCode = await FlutterBarcodeScanner.scanBarcode(
//         '#040000', // Color de fondo del botón de escaneo
//         'Cancelar', // Texto del botón de cancelar
//         true, // Usar el modo de escaneo inverso
//         ScanMode.QR, // Tipo de escaneo (código QR en este caso)
//       );

//       if (qrCode != '-1' ) {
//         // Procesa el código QR escaneado y realiza la navegación
//         final uri = Uri.parse(qrCode);
        

//         if (uri.scheme == 'myapp' && uri.host == 'item' && uri.pathSegments.length == area) {
//           final index = uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : '0';
          
//           context.pushReplacement('/item/$index'); 
//           // Redirige a la pantalla de detalles
//         } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Este QR es del area de $area y no tienes acceso a ella'),
//           duration: const Duration(seconds: 4),
//           backgroundColor: const Color.fromARGB(255, 206, 34, 22),
//         )
//       );
//         }
//       } else {
//         // ignore: avoid_print
//         print('Escaneo cancelado.');
//       }
//     } catch (e) {
//       // ignore: avoid_print
//       print('Error: $e');
//     }
//   }
// }
