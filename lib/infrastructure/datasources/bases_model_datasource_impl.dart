
import 'package:clash_app/domain/datasources/bases_model_datasource.dart';
import 'package:clash_app/infrastructure/models/bases_model.dart';
import 'package:clash_app/services/bases_services.dart';

class BasesModelDatasourceImpl implements BasesModelDatasource{
  @override
  Future<List<BasesModel>> obtenerFavoriteBases() {
  
    throw UnimplementedError();
  }

  @override
  Future<List<BasesModel>> obtenerTodasBases() async {
   

    await Future.delayed(const Duration(seconds:3));
    return mockData.map((data) => BasesModel.convertirJson(data)).toList();

  }




}