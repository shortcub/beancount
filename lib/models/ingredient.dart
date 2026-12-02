/// One ingredient the owner counts at closing.
class Ingredient {
  final String name;
  final String unit;
  final double target;
  double previous;
  double current;
  bool checked = false; // true after "Check stock" is pressed

  Ingredient(this.name, this.unit, this.target, this.previous, this.current);
}
