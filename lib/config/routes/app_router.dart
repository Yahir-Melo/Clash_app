import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:clash_app/screens/bases_screen.dart';
import 'package:clash_app/screens/favorite_screen.dart';
import 'package:clash_app/widgets/home_navigation_bar.dart';

final GoRouter rutas = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const Home(),
    ),
    

    // GoRoute(
    //   path: '/Favorites',
    //   pageBuilder: (context, state) {
    //     return CustomTransitionPage(
    //       transitionDuration: const Duration(milliseconds: 500),
    //       key: state.pageKey,
    //       child:  QRScanScreen(),
    //       transitionsBuilder: (context, animation, secondaryAnimation, child) {
    //         final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
    //         return SlideTransition(
    //           position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero).animate(curvedAnimation),
    //           child: child,
    //         );
    //       },
    //     );
    //   },
    // ),


    GoRoute(
      path: '/item/:index',
      pageBuilder: (context, state) {
        final index = int.parse(state.pathParameters['index']!);
        return CustomTransitionPage(
          transitionDuration: const Duration(milliseconds: 500),
          key: state.pageKey,
          child: DetailsBaseScreen(index: index),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnimation = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
            return SlideTransition(
              position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero).animate(curvedAnimation),
              child: child,
            );
          },
        );
      },
    ),



  ],



 // No redirige a ninguna otra ruta
);



// final GoRouter routes = GoRouter(

//   initialLocation: '/',
//   routes: [
//      GoRoute(
//       path: '/',
//       builder: (context, state) => const Home(),
//     ),

//      GoRoute(
//       path: '/Favorites',
//       builder: (context, state) => const Home(),
//     ),


//      GoRoute(
//       path: '/QRScan',
//       builder: (context, state) => const Home(),
//     ),

//      GoRoute(
//       path: '/item/:index',
//       builder: (context, state) {
//         final index = int.parse(state.pathParameters['index']!);
//         return ItemDetailsScreen(index: index);
//       },
//     ),

//   ],
// );