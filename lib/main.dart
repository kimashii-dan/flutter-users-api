import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/env.dart';
import 'features/users/fake_user_repository.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_cache.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final host = kDebugMode ? prefs.getString('api_host') ?? Env.host : Env.host;
  final UserRepository repo = Env.useFakes
      ? FakeUserRepository()
      : HttpUserRepository(ApiClient(host: host), UsersCache());
  runApp(
    ChangeNotifierProvider(
      create: (_) => UsersModel(repo)..load(),
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Users', home: UsersScreen());
  }
}
