import 'dart:convert';

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

abstract interface class UserRepository {
  Future<List<User>> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, this._cache);

  final ApiClient _api;
  final UsersCache _cache;

  @override
  Future<List<User>> getAll() async {
    try {
      final json = await _api.get(Uri.https(_api.host, '/users'));
      final users = _parse(
        'users',
        () => (json as List)
            .map((e) => User.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      await _cache.save(users);
      return users;
    } on NoConnectionException {
      final cached = await _cache.load();
      if (cached == null) rethrow;
      return cached;
    }
  }

  @override
  Future<User> getById(int id) async {
    final json = await _api.get(Uri.https(_api.host, '/users/$id'));
    return _parse(
      'users/$id',
      () => User.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<User> create(User draft) async {
    final json = await _api.post(
      Uri.https(_api.host, '/users'),
      jsonEncode(draft.toJson()),
    );
    return _parse('users', () => User.fromJson(json as Map<String, dynamic>));
  }

  T _parse<T>(String where, T Function() parse) {
    try {
      return parse();
    } on TypeError catch (e) {
      throw BadResponseException('$where: $e');
    } on FormatException catch (e) {
      throw BadResponseException('$where: $e');
    }
  }
}
