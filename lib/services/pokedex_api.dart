import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pokedex/model/pokemon_model.dart';

class PokeApi{
  static const String _url='https://raw.githubusercontent.com/Biuni/PokemonGo-Pokedex/master/pokedex.json';

  static Future<List<PokemonModel>> getPokemonData() async{
    List<PokemonModel> _list=[];
    var result =await Dio().get(_url);
    var pokeList=jsonDecode(result.data)['pokemon']; //Dio da normalde decode yapmaya gerek yok ama benim url'im json ile bittiği için yapmalıyım
    
    if(pokeList is List){
      _list=pokeList.map((e)=>PokemonModel.fromJson(e)).toList();
    }else{
      return [];
    }


    return _list;
  }





}