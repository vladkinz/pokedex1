import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex1/pokemon_model.dart';

class PokemonDetailScreen extends StatefulWidget {
  final List<PokedexModel> pokemons;
  final int index;

  const PokemonDetailScreen({
    super.key,
    required this.pokemons,
    required this.index,
  });

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.index;
  }

  PokedexModel get currentPokemon => widget.pokemons[currentIndex];

  String formatNumber(int n) => n.toString().padLeft(3, '0');

  @override
  Widget build(BuildContext context) {
    final p = currentPokemon;

    return SafeArea(
      child: Scaffold(
        backgroundColor: p.color,
        body: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.catching_pokemon,
                color: Colors.white.withValues(alpha: 0.2),
                size: 250,
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.of(context).size.height * 0.75,
                margin: const EdgeInsets.all(6),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 70),
                      Center(child: _TypeChips(types: p.types, color: p.color)),
                      const SizedBox(height: 16),
                      Center(child: Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: p.color))),
                      const SizedBox(height: 12),
                      _AboutRow(pokemon: p),
                      const SizedBox(height: 14),
                      Text(p.description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, height: 1.4, color: Colors.black87)),
                      const SizedBox(height: 24),
                      _BaseStatsBlock(pokemon: p),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: _buildDetailToolBar(context, p),
            ),

            Positioned(
              top: 70,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 24),
                    onPressed: currentIndex > 0 ? () => setState(() => currentIndex--) : null,
                  ),

                  SizedBox(
                    height: 240,
                    width: 240,
                    child: Image.network(
                      p.imageUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 24),
                    onPressed: currentIndex < widget.pokemons.length - 1 ? () => setState(() => currentIndex++) : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _buildDetailToolBar(BuildContext context, PokedexModel p) {
    return Row(
      children: [
        const SizedBox(width: 16),
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 30, color: Colors.white),
        ),
        const SizedBox(width: 6),
        Text(
          p.name,
          style: const TextStyle(
            fontSize: 26,
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Text(
          '#${formatNumber(p.number)}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}


class _TypeChips extends StatelessWidget {
  final List<String> types;
  final Color color;

  const _TypeChips({required this.types, required this.color});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: types
          .map(
            (t) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            t,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      )
          .toList(),
    );
  }
}

class _AboutRow extends StatelessWidget {
  final PokedexModel pokemon;

  const _AboutRow({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _AboutItem(
            title: 'Weight',
            value: '${pokemon.weight} kg',
          ),
        ),
        _divider(),
        Expanded(
          child: _AboutItem(
            title: 'Height',
            value: '${pokemon.height} m',
          ),
        ),
        _divider(),
        Expanded(
          child: _AboutItem(
            title: 'Move',
            value: pokemon.move,
          ),
        ),
      ],
    );
  }

  Widget _divider() => Container(
    width: 1,
    height: 44,
    color: Colors.black12,
  );
}

class _AboutItem extends StatelessWidget {
  final String title;
  final String value;

  const _AboutItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BaseStatsBlock extends StatelessWidget {
  final PokedexModel pokemon;
  final int maxStat;

  const _BaseStatsBlock({required this.pokemon, this.maxStat = 200});

  @override
  Widget build(BuildContext context) {
    final entries = pokemon.baseStats.entries();
    final total = entries.fold<int>(0, (sum, e) => sum + e.value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            'Base Stats',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: pokemon.color,
            ),
          ),
        ),
        const SizedBox(height: 8),

        ...entries.map(
              (e) => _StatBarRow(
            label: e.key,
            value: e.value,
            color: pokemon.color,
            max: maxStat,
          ),
        ),

        const SizedBox(height: 8),

      ],
    );
  }
}

class _StatBarRow extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final int max;

  const _StatBarRow({
    required this.label,
    required this.value,
    required this.color,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (value / max).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
          SizedBox(
            width: 34,
            child: Text(
              value.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.black12,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
