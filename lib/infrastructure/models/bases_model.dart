


class BasesModel {

final int idBase;
final String linkBase;
final String descripcion;
final int vecesCopiado;
final int idAyuntamiento;
// final bool esFavorito;

BasesModel({
  required this.linkBase,
  required this.descripcion,
  required this.vecesCopiado,
  required this.idAyuntamiento,
  required this.idBase ,
  // required this.esFavorito 
  });


//? Funcion para simular el proceso de creacion desde JSON

factory BasesModel.convertirJson( Map<String,dynamic> datoApi){

 return BasesModel(
  idBase: datoApi['idBase'],
  linkBase: datoApi['linkBase'], 
  descripcion: datoApi ['descripcion'], 
  vecesCopiado: datoApi['vecesCopiado'], 
  idAyuntamiento: datoApi['idAyuntamiento'], 
  // esFavorito: datoApi['esFavorito '], 
  
  );

}


}



