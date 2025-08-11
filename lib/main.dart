import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import 'controllers/category_controller.dart';
import 'controllers/movements_controller.dart';

import 'package:control_gastos/src/views/home_page.dart';
import 'package:control_gastos/src/views/login_page.dart';
import 'package:control_gastos/src/views/register_page.dart';
import 'package:control_gastos/src/views/agregar_movimiento_page.dart';
import 'package:control_gastos/src/views/category_settings_page.dart';
import 'package:control_gastos/src/views/category_selection_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await GetStorage.init();

  //Inicializar controladores globales
  Get.put(CategoryController());
  Get.put(MovementsController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Control de Gastos',
      routerConfig: GoRouter(
        initialLocation: '/login',
        redirect: (context, state) {
          final isLoggedIn = GetStorage().read('isLoggedIn') ?? false;

          if (!isLoggedIn &&
              state.matchedLocation != '/login' &&
              state.matchedLocation != '/register') {
            return '/login';
          }

          return null;
        },
        routes: [
          GoRoute(
            name: 'home',
            path: '/home/:user',
            builder: (context, state) {
              final user = state.pathParameters['user']!;
              return HomePage(user: user);
            },
          ),
          GoRoute(
            name: 'login',
            path: '/login',
            builder: (context, state) => LoginPage(),
          ),
          GoRoute(
            name: 'register',
            path: '/register',
            builder: (context, state) => RegistroPage(),
          ),
          GoRoute(
            name: 'add',
            path: '/add',
            builder: (context, state) => const AgregarMovimientoPage(),
          ),
          GoRoute(
            name: 'categorySelection',
            path: '/category-selection/:type',
            builder: (context, state) {
              final isIncome = state.pathParameters['type'] == 'income';
              return CategorySelectionPage(isIncome: isIncome);
            },
          ),
          GoRoute(
            name: 'categorySettings',
            path: '/category-settings/:type',
            builder: (context, state) {
              final isIncome = state.pathParameters['type'] == 'income';
              return CategorySettingsPage(isIncome: isIncome);
            },
          ),
        ],
      ),
    );
  }
}

//99 lineas funcional con el home_page de 86 lineas
