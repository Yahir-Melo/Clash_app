

import 'package:clash_app/infrastructure/models/bases_model.dart';

abstract class BasesModelDatasource{
  
Future<List<BasesModel>> obtenerTodasBases();

Future<List<BasesModel>> obtenerFavoriteBases();


}