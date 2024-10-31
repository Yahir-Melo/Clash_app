


import 'package:clash_app/domain/repositories/bases_model_repository.dart';
import 'package:clash_app/infrastructure/models/bases_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bases_provider_riverpod.g.dart';

@riverpod
class Base extends _$Base {
  late final BasesModelRepository basesModelDatasource;
  @override
  Future<List<BasesModel>> build() async {

    return await basesModelDatasource.obtenerFavoriteBases(); 
  }
}





  
