part of 'shelfy.dart';

abstract class Injectable {
  Set<Instance> _instances = {};

  T findInstance<T extends Object>() {
    try {
      return _instances.firstWhere((i) => i.instance is T).instance as T;
    } catch (e) {
      throw Exception('Instance of type $T not found');
    }
  }

  void setInstance<T extends Object>(T instance, {String? tag}) {
    _instances.add(Instance<T>(instance, tag: tag));
  }

  Injectable _update(Injectable injectable) {
    _instances = injectable._instances;
    return this;
  }

  Injectable _merge(Injectable injectable) {
    _instances.addAll(injectable._instances);
    return this;
  }
}

class Instance<T extends Object> {
  final T instance;
  final String? tag;

  const Instance(this.instance, {required this.tag});

  @override
  bool operator ==(covariant Instance<T> other) {
    if (identical(this, other)) return true;

    return other.instance == instance && other.tag == tag;
  }

  @override
  int get hashCode => instance.hashCode ^ tag.hashCode;

  @override
  String toString() => '$runtimeType(instance: $instance, tag: $tag)';
}
