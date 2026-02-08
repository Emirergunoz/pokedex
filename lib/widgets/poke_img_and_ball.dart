import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pokedex/constans/ui_helper.dart';
import 'package:pokedex/model/pokemon_model.dart';

class PokeImgAndBall extends StatelessWidget {
  final PokemonModel pokemon;
  const PokeImgAndBall({required this.pokemon,super.key});

  @override
  Widget build(BuildContext context) {
    String pokeballImageUrl="images/pokeball.png";
    return Stack(
      children: [
        Align(
          alignment: Alignment.bottomRight,
          child: Image.asset(
            
            pokeballImageUrl,
            width: UiHelper.calculatePokeImgAndBallSize(),
            height: UiHelper.calculatePokeImgAndBallSize(),
            fit: BoxFit.fitHeight,
            ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Hero(
            tag: pokemon.id!,
            child: CachedNetworkImage(
              imageUrl: pokemon.img ?? '',
              errorWidget: (context, url, error)=>Icon(Icons.ac_unit),
              width: UiHelper.calculatePokeImgAndBallSize(),
              height: UiHelper.calculatePokeImgAndBallSize(),
              fit: BoxFit.fitHeight,
              placeholder: (context,url)=>CircularProgressIndicator(),
            ),
          ),
        ),
      ],
    );
  }
}