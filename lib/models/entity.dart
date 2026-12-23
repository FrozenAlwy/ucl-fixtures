/// Base class for every object that is stored in the database.
abstract class Entity {
  const Entity(this.id);

  final String id;

  Map<String, dynamic> toMap();
}
