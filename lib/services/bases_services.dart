//? lista simulada de datos (Mock Data):

import 'package:clash_app/infrastructure/models/bases_model.dart';

import 'package:clash_app/services/bases_services.dart';

List<Map<String,dynamic>> mockData =[

 {
    
 "idBase" : 1 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/farm/original/th3_farm_110.jpg?u=1704551407',  
 "descripcion" : '',
 "vecesCopiado": 38 ,
 "idAyuntamiento": 3 ,
 "esFavorito": true ,

 },

 {

 "idBase" : 2 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/farm/original/th3_farm_109.jpg?u=1666888927',  
 "descripcion": '' ,
 "vecesCopiado":  89,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },

 {

 "idBase" : 3 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/defence/original/th3_defence_97.jpg?u=1666894327',  
 "descripcion": '' ,
 "vecesCopiado":  17,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },

 {

 "idBase" : 4 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/defence/original/th3_defence_45.jpg',  
 "descripcion": '' ,
 "vecesCopiado":  90,
 "idAyuntamiento": 3 ,
 "esFavorito": false,

 },


 {

 "idBase" : 5 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/farm/original/th3_farm_110.jpg?u=1704551407',  
 "descripcion": '' ,
 "vecesCopiado":  23,
 "idAyuntamiento": 3 ,
 "esFavorito": true ,

 },
 {

 "idBase" : 6 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/farm/original/th3_farm_109.jpg?u=1666888927',  
 "descripcion": '' ,
 "vecesCopiado":  63,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },
 {

 "idBase" : 7 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/defence/original/th3_defence_97.jpg?u=1666894327',  
 "descripcion": '' ,
 "vecesCopiado":  123,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },
 {

 "idBase" : 8 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th3_plans/defence/original/th3_defence_45.jpg',  
 "descripcion": '' ,
 "vecesCopiado":  12314,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },
 {

 "idBase" : 9 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th16_plans/war/original/th16_war_48.jpg',  
 "descripcion": '' ,
 "vecesCopiado":  54232,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },
 {

 "idBase" : 10 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th16_plans/war/original/th16_war_48.jpg',  
 "descripcion": '' ,
 "vecesCopiado": 6234,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },
 {


 "idBase" : 11 ,
 "linkBase": 'https://clashofclans-layouts.com/pics/th13_plans/defence/original/th13_defence_109.jpg',  
 "descripcion": '' ,
 "vecesCopiado":  9888,
 "idAyuntamiento": 3 ,
 "esFavorito": false ,

 },

 


];

class BaseService{


 Future<List <BasesModel> > fetchMockData() async{

    await Future.delayed(const Duration(seconds:3));
    return mockData.map((data) => BasesModel.convertirJson(data)).toList();
}


}
