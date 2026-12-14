import 'package:flutter_test/flutter_test.dart';

import 'package:cloupbi/main.dart';

void main() {
  group('Post.fromMap', () {
    test('lee el conteo de likes y si el usuario dio like', () {
      final post = Post.fromMap({
        'id': 'p1',
        'body': 'hola',
        'created_at': DateTime.now().toIso8601String(),
        'post_likes': [
          {'count': 7},
        ],
        'liked_by_me': true,
      });
      expect(post.likes, 7);
      expect(post.liked, isTrue);
    });

    test('sin datos de likes queda en 0 y sin marcar', () {
      final post = Post.fromMap({'id': 'p2', 'post_likes': <dynamic>[]});
      expect(post.likes, 0);
      expect(post.liked, isFalse);
    });
  });

  group('validateNewPassword', () {
    test('rechaza contraseñas cortas', () {
      expect(validateNewPassword('123', '123'), isNotNull);
    });
    test('rechaza confirmaciones distintas', () {
      expect(validateNewPassword('secreta1', 'secreta2'), isNotNull);
    });
    test('acepta contraseñas válidas e iguales', () {
      expect(validateNewPassword('secreta1', 'secreta1'), isNull);
    });
  });

  testWidgets('muestra el aviso de configuración inicial de CloUP BI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CloUpBiApp());
    await tester.pump();

    expect(find.byType(BrandMark), findsOneWidget);
    expect(find.byType(ConfigurationNotice), findsOneWidget);
    expect(find.text('Falta configurar Supabase'), findsOneWidget);
  });
}
