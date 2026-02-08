import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex/constans/constans.dart';
import 'package:pokedex/model/pokemon_model.dart';

class PokeTypeName extends StatelessWidget {
  final PokemonModel pokemon;
  const PokeTypeName({required this.pokemon,super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 0.05.sh),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(pokemon.name ?? '',style: Constants.pokemonNameTextStyle(),)),
              Text('#${pokemon.num}',style: Constants.pokemonNameTextStyle(),),
            ],
          ),
          SizedBox(
            height: 0.02.sh,
          ),
          Chip(label: Text(pokemon.type?.join(' , ') ?? '',style: Constants.typeChipTextStyle(),)),
        ],
      ),
    );
  }
}