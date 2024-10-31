import 'package:flutter/material.dart';
import 'package:clash_app/domain/repositories/bases_model_repository.dart';
import 'package:clash_app/infrastructure/models/bases_model.dart';
import 'package:clash_app/infrastructure/repositories/bases_model_repository_impl.dart';


class BasesProvider with ChangeNotifier {

  final BasesModelRepository basesModelDatasource;
  List<BasesModel> _bases = [];
  bool _isLoading = false;

  BasesProvider({required this.basesModelDatasource});


  List<BasesModel> get bases => _bases;
  bool get isLoading => _isLoading;

  Future<void> loadBases() async {
    _isLoading = true;
    notifyListeners();

    try {
      _bases = await basesModelDatasource.obtenerTodasBases();
    } catch (e) {
      print("Error al cargar las Bases: $e");
    } finally {
      _isLoading = false;
      notifyListeners(); // Notifica a la UI que ha terminado de cargar
    }
  }
}
