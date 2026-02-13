class BaseStats {
  final int hp, atk, def, satk, sdef, spd;

  const BaseStats({
    required this.hp,
    required this.atk,
    required this.def,
    required this.satk,
    required this.sdef,
    required this.spd,
  });

  List<MapEntry<String, int>> entries() => [
    MapEntry('HP', hp),
    MapEntry('ATK', atk),
    MapEntry('DEF', def),
    MapEntry('SATK', satk),
    MapEntry('SDEF', sdef),
    MapEntry('SPD', spd),
  ];
}
