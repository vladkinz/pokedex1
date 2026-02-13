import 'package:flutter/material.dart';
import 'package:pokedex1/pokedex_detail_screen.dart';
import 'package:pokedex1/pokemon_model.dart';
import 'package:pokedex1/text_style.dart';

import 'baseStats.dart';

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();
}

class _PokedexScreenState extends State<PokedexScreen> {
  String formatNumber(int n) => n.toString().padLeft(3, '0');

  final bulbaUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png';
  final charmaUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png';
  final squirtleUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png';
  final butterfreeUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/12.png';
  final pikachuUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/25.png';
  final gastlyUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/92.png';
  final dittoUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/132.png';
  final mewUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/151.png';
  final aronUrl =
      'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/304.png';
  late List<PokedexModel> listPokemon;

  @override
  void initState() {
    super.initState();
    listPokemon = [
      PokedexModel(
        name: 'Bulbasaur',
        number: 001,
        imageUrl: bulbaUrl,
        color: Colors.lightGreen,
        types: ['Grass', 'Poison'],
        description:
            'There is a plant seed on its back right from the day this Pokémon is born. The seed slowly grows larger.',
        height: 0.7,
        weight: 6.9,
        move: 'Chlorophyll Overgrow',
        baseStats: const BaseStats(
          hp: 45,
          atk: 49,
          def: 49,
          satk: 65,
          sdef: 65,
          spd: 45,
        ),
      ),
      PokedexModel(
        name: 'Charmander',
        number: 004,
        imageUrl: charmaUrl,
        color: Colors.deepOrangeAccent,
        types: ['Fire'],
        description:
            'It has a preference for hot things. When it rains, steam is said to spout from the tip of its tail.',
        height: 0.6,
        weight: 8.5,
        move: 'Mega-Punch Fire-Punch',
        baseStats: const BaseStats(
          hp: 39,
          atk: 52,
          def: 43,
          satk: 60,
          sdef: 50,
          spd: 65,
        ),
      ),
      PokedexModel(
        name: 'Squirtle',
        number: 007,
        imageUrl: squirtleUrl,
        color: Colors.blue,
        types: ['Water'],
        description:
            'When it retracts its long neck into its shell, it squirts out water with vigorous force.',
        height: 0.5,
        weight: 9.0,
        move: 'Torrent Rain-Dish',
        baseStats: const BaseStats(
          hp: 44,
          atk: 48,
          def: 65,
          satk: 50,
          sdef: 64,
          spd: 43,
        ),
      ),
      PokedexModel(
        name: 'Butterfree',
        number: 012,
        imageUrl: butterfreeUrl,
        color: Colors.lime,
        types: ['Bug', 'Flying'],
        description:
            'In battle, it flaps its wings at great speed to release highly toxic dust into the air.',
        height: 1.1,
        weight: 32.0,
        move: 'Compound-Eye Tinted-Lens',
        baseStats: const BaseStats(
          hp: 60,
          atk: 45,
          def: 50,
          satk: 90,
          sdef: 80,
          spd: 70,
        ),
      ),
      PokedexModel(
        name: 'Pikachu',
        number: 025,
        imageUrl: pikachuUrl,
        color: Colors.yellow,
        types: ['Electric'],
        description:
            'Pikachu that can generate powerful electricity have cheek sacs that are extra soft and super stretchy.',
        height: 0.4,
        weight: 6.0,
        move: 'Mega-Punch Pay-Day',
        baseStats: const BaseStats(
          hp: 35,
          atk: 55,
          def: 40,
          satk: 50,
          sdef: 50,
          spd: 90,
        ),
      ),
      PokedexModel(
        name: 'Gastly',
        number: 92,
        imageUrl: gastlyUrl,
        color: Colors.deepPurple,
        types: ['Ghost', 'Type'],
        height: 1.3,
        weight: 0.1,
        move: 'Levitate',
        description:
            'Born from gases, anyone would faint if engulfed by its gaseous body.',
        baseStats: const BaseStats(
          hp: 30,
          atk: 35,
          def: 30,
          satk: 100,
          sdef: 35,
          spd: 80,
        ),
      ),
      PokedexModel(
        name: 'Ditto',
        number: 132,
        imageUrl: dittoUrl,
        color: Colors.brown,
        types: ['Normal'],
        description:
            'It can reconstitute its entire cellular structure to change into what it sees, but it returns to normal when it relaxes.',
        height: 0.3,
        weight: 4.0,
        move: 'Limber Imposter',
        baseStats: const BaseStats(
          hp: 48,
          atk: 48,
          def: 48,
          satk: 48,
          sdef: 48,
          spd: 48,
        ),
      ),
      PokedexModel(
        name: 'Mew',
        number: 152,
        imageUrl: mewUrl,
        color: Colors.pinkAccent,
        types: ['Psychic'],
        height: 0.4,
        weight: 4.0,
        move: 'Synchronize',
        description:
            'When viewed through a microscope, this Pokémon’s short, fine, delicate hair can be seen.',
        baseStats: const BaseStats(
          hp: 100,
          atk: 100,
          def: 100,
          satk: 100,
          sdef: 100,
          spd: 100,
        ),
      ),
      PokedexModel(
        name: 'Aron',
        number: 304,
        imageUrl: aronUrl,
        color: Colors.blueGrey,
        types: ['Steel', 'Rock'],
        description:
            'It eats iron ore - and sometimes railroad tracks - to build up the steel armor that protects its body.',
        height: 0.4,
        weight: 60.0,
        move: 'Sturdy Rock-Head',
        baseStats: const BaseStats(
          hp: 50,
          atk: 70,
          def: 100,
          satk: 40,
          sdef: 40,
          spd: 30,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            children: [
              buildToolbar(),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio:
                        0.8,
                  ),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final item = listPokemon[index];
                    return pokemonCard(context, item);
                  },
                  itemCount: listPokemon.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget pokemonCard(BuildContext context, PokedexModel model) {
    return GestureDetector(
      onTap: () {
        final index = listPokemon.indexOf(model);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) =>
                PokemonDetailScreen(pokemons: listPokemon, index: index),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: model.color, width: 4),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 4),
              child: Align(
                alignment: Alignment.topRight,
                child: Text(
                  '#${formatNumber(model.number)}',
                  style: TextStyle(color: model.color, fontSize: 12),
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Image.network(model.imageUrl, fit: BoxFit.contain),
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(
                color: model.color,

                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(11),
                  bottomRight: Radius.circular(11),
                ),
              ),
              child: Text(
                model.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row buildToolbar() {
    return Row(
      children: [
        Icon(Icons.catching_pokemon, size: 50),
        SizedBox(width: space16),
        Text('Pokédex', style: AppTextStyle().text24Bold),
        Spacer(),
        Text('#', style: AppTextStyle().text24Bold),
        Icon(Icons.arrow_downward_sharp, size: 30),
      ],
    );
  }
}
