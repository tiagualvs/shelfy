part of 'shelfy.dart';

abstract interface class Injectable {
  Set<Instance> _instances = {};

  T findInstance<T>() {
    try {
      return _instances.firstWhere((i) => i.instance is T).instance as T;
    } catch (e) {
      throw Exception('Instance of type $T not found');
    }
  }

  void setInstance<T>(T instance, {String? tag}) {
    _instances.add(Instance(instance, tag: tag));
  }

  void _update(Injectable injectable) {
    _instances = injectable._instances;
  }

  void _merge(Injectable injectable) {
    _instances.addAll(injectable._instances);
  }
}

class Instance<T> {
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
