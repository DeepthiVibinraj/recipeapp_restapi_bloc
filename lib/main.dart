import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipehut/data/repositories/auth_repository.dart';
import 'package:recipehut/services/api_service.dart';
import 'package:recipehut/services/storage_service.dart';
import 'package:recipehut/view_models/bloc/auth/auth_bloc.dart';
import 'package:recipehut/view_models/bloc/home/home_bloc.dart';
import 'package:recipehut/views/auth/login_page.dart';
import 'package:recipehut/views/auth/signup_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepo = AuthRepository();
  final StorageService storage = StorageService();
  final apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(authRepo: authRepo, storage: storage),
        ),
        BlocProvider(
          create: (_) => HomeBloc(apiService),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Auth App',
        initialRoute: '/',
        routes: {
          '/': (context) => LoginPage(),
          '/signup': (context) => SignupPage(),
        },
      ),
    );
  }
}
