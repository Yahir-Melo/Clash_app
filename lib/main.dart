import 'package:flutter/material.dart';
import 'package:clash_app/config/routes/app_router.dart';
import 'package:clash_app/infrastructure/datasources/bases_model_datasource_impl.dart';
import 'package:clash_app/infrastructure/repositories/bases_model_repository_impl.dart';
import 'package:clash_app/providers/bases_provider.dart';
import 'package:clash_app/providers/star_animation_provider.dart';
// import 'package:riverpod_hive/widgets/home_navigation_bar.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final basesModelRepository = BasesModelRepositoryImpl(basesDatasource: BasesModelDatasourceImpl());

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BasesProvider(basesModelDatasource: basesModelRepository)),
        // ChangeNotifierProvider(create: (_) => StarAnimationProvider()),
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor:const Color.fromARGB(255, 44, 31, 3)),
          useMaterial3: true,
        ),
        routerConfig: rutas,
      ),
    );
  }
}
