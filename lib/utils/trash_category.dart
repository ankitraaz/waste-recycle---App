enum MaterialType { plastic, paper, glass, metal, battery }

extension MaterialTypeExtension on MaterialType {
  String get name {
    switch (this) {
      case MaterialType.plastic:
        return 'Plastic';
      case MaterialType.paper:
        return 'Paper';
      case MaterialType.glass:
        return 'Glass';
      case MaterialType.metal:
        return 'Metal';
      case MaterialType.battery:
        return 'Battery';
    }
  }
}
