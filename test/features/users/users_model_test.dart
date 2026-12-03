import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/fake_user_repository.dart';
import 'package:users_api/features/users/users_model.dart';

void main() {
  test('load gives 2 items and no error', () async {
    final model = UsersModel(FakeUserRepository());
    await model.load();
    expect(model.items.length, 2);
    expect(model.error, isNull);
  });

  test('failing repository sets NoConnectionException', () async {
    final model = UsersModel(FakeUserRepository(fail: true));
    await model.load();
    expect(model.error, isA<NoConnectionException>());
  });
}
