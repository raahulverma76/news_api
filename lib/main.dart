import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'blocs/news_event.dart';
import 'repositories/news_repository.dart';
import 'blocs/news_bloc.dart';
import 'blocs/random_news_cubit.dart';
import 'ui/login/login_screen.dart';
import 'ui/home/home_screen.dart';
import 'ui/category/category_screen.dart';
import 'ui/splash/splashscreen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env"); // optional: loads API key if using .env
  final repo = NewsRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NewsBloc(repo)..add(LoadTopHeadlines())),
        BlocProvider(create: (_) => RandomNewsCubit()),
        BlocProvider(create: (_) => NewsBloc(repo)..add(LoadFullNews())),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (_) => const SplashScreen(),
        '/home': (_) => const HomeScreen(),
        '/category': (_) => const CategoryScreen(),
      },
    );
  }
}
