import 'package:clash_app/domain/datasources/bases_model_datasource.dart';
import 'package:clash_app/domain/repositories/bases_model_repository.dart';
import 'package:clash_app/infrastructure/models/bases_model.dart';

class BasesModelRepositoryImpl implements BasesModelRepository{
 
 final BasesModelDatasource basesDatasource;
   
   BasesModelRepositoryImpl({required this.basesDatasource});


  @override
  Future<List<BasesModel>> obtenerFavoriteBases() {
    // TODO: implement obtenerFavoriteBases
    throw UnimplementedError();
  }


  
  @override
  Future<List<BasesModel>> obtenerTodasBases() {
   
   return basesDatasource.obtenerTodasBases();
  }

}