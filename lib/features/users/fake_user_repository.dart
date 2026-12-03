import '../../core/api/api_exception.dart';
import 'user.dart';
import 'user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false});

  final bool fail;

  static const _users = [
    User(
      id: 1,
      name: 'Aigerim Sadykova',
      username: 'aigerim',
      email: 'aigerim@example.kz',
      phone: '+7 701 000 0001',
      address: Address(
        street: 'Abay Ave',
        suite: '1',
        city: 'Almaty',
        zipcode: '050000',
        geo: Geo(lat: 43.24, lng: 76.89),
      ),
      company: (name: 'Steppe Soft', catchPhrase: 'Fast and offline'),
    ),
    User(
      id: 2,
      name: 'Nurlan Bekov',
      username: 'nurlan',
      email: 'nurlan@example.kz',
      phone: '+7 701 000 0002',
      address: Address(
        street: 'Kabanbay Batyr',
        suite: '2',
        city: 'Astana',
        zipcode: '010000',
        geo: Geo(lat: 51.13, lng: 71.43),
      ),
      company: (name: 'Steppe Soft', catchPhrase: 'Fast and offline'),
    ),
  ];

  @override
  Future<List<User>> getAll() async {
    if (fail) throw const NoConnectionException();
    return _users;
  }

  @override
  Future<User> getById(int id) async {
    if (fail) throw const NoConnectionException();
    return _users.firstWhere((u) => u.id == id);
  }

  @override
  Future<User> create(User draft) async {
    if (fail) throw const NoConnectionException();
    return draft;
  }
}
