import 'package:kt_dart/kt.dart';
import 'package:test/test.dart';

class _A {}

class _B implements _A {}

void main() {
  // https://github.com/passsy/kt.dart/issues/191
  group('issue #191', () {
    test('minus with a list of a subtype does not throw', () {
      final a = _A();
      final b = _B();
      final KtList<_A> listA = listOf<_A>(a);
      final KtList<_B> listB = listOf<_B>(b);

      // `b` is not equal to `a`, so the result keeps `a`.
      // Used to throw: "type '_A' is not a subtype of type '_B' of 'element'".
      final result = listA.minus(listB);
      expect(result.toList().asList(), [a]);
    });

    test('minus with a casted list of a subtype does not throw', () {
      final a = _A();
      final b = _B();
      final KtList<_A> listA = listOf<_A>(a);

      final result = listA.minus(listOf<_B>(b).cast<_A>());
      expect(result.toList().asList(), [a]);
    });

    test('minus removes shared elements across subtype collections', () {
      final shared = _B();
      final a = _A();
      final KtList<_A> listA = listOf<_A>(a, shared);
      final KtList<_B> listB = listOf<_B>(shared);

      final result = listA.minus(listB);
      expect(result.toList().asList(), [a]);
    });

    test('contains tolerates a supertype element', () {
      final KtList<_B> listB = listOf<_B>(_B());
      // Querying with an unrelated supertype instance returns false
      // instead of throwing.
      expect(KtIterableExtensions<_A>(listB.cast<_A>()).contains(_A()), isFalse);
    });

    test('set minus with a set of a subtype does not throw', () {
      final a = _A();
      final b = _B();
      final KtSet<_A> setA = setOf<_A>(a);
      final KtSet<_B> setB = setOf<_B>(b);

      final result = setA.minus(setB);
      expect(result.toSet().size, 1);
      expect(result.contains(a), isTrue);
    });
  });
}
