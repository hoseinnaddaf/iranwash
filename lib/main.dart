import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iranwash/features/feature_customer/presentation/blocs/customer/customer_cubit.dart';
import 'package:iranwash/features/feature_order/data/model/invoice_data.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/area/area_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/deliver/deliver_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/insert/insert_order_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/order_detail/order_detail_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/blocs/service/service_cubit.dart';
import 'package:iranwash/features/feature_order/presentation/screens/add_order_offline_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/offline_orders_list_page.dart';
import 'package:iranwash/features/feature_order/presentation/screens/order_detail_screen.dart';
import 'package:iranwash/features/feature_request/presentaion/screens/request_list_page.dart';
import 'package:iranwash/features/feature_setting/presentation/print_home.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:url_strategy/url_strategy.dart';

import 'common/blocs/bottom_nav_cubit/bottom_nav_cubit.dart';
import 'invoice_page.dart';

import 'config/app_colors.dart';
import 'config/my_theme.dart';

import 'features/feature_auth/presentaion/screens/signin_screen.dart';
import 'features/feature_customer/presentation/screens/customer_list_page.dart';
import 'features/feature_home/presentaion/screens/home_screen.dart';
import 'features/feature_intro/presentaion/blocs/splash_cubit/splash_cubit.dart';
import 'features/feature_intro/presentaion/screens/spalsh_screen.dart';

import 'features/feature_order/presentation/screens/add_order_page.dart';
import 'features/feature_order/presentation/screens/order_list_page.dart';
import 'features/feature_order/presentation/screens/order_ready_list_page.dart';
import 'locator.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initLocator();

  setPathUrlStrategy();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryColorDark,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.primaryColor,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => InsertOrderCubit(locator())),
          BlocProvider(create: (_) => DeliverCubit(locator())),
          BlocProvider(create: (_) => SplashCubit(locator())),
          BlocProvider(create: (_) => CustomerCubit(locator())),
          BlocProvider(create: (_) => AreaCubit(locator())),
          BlocProvider(create: (_) => ServiceCubit(locator())),
          BlocProvider(create: (_) => BottomNavCubit()),
          BlocProvider(create: (_) => OrderDetailCubit(locator())),
        ],
        child: const MyApp(),
      ),
    );
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? _token;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (BuildContext context, Widget? child) {
        child = BotToastInit()(context, child);
        return child;
      },
      navigatorObservers: [BotToastNavigatorObserver()],
      themeMode: ThemeMode.dark,
      theme: MyThemes.lightTheme,
      darkTheme: MyThemes.darkTheme,
      initialRoute: "/",
      locale: const Locale("fa", "IR"),
      supportedLocales: const [Locale("fa", "IR"), Locale("en", "US")],
      localizationsDelegates: const [
        PersianMaterialLocalizations.delegate,
        PersianCupertinoLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        SigninScreen.routeName: (context) => const SigninScreen(),
        RequestListPage.routeName: (context) => const RequestListPage(),
        OrderListPage.routeName: (context) => const OrderListPage(),
        OrdersReadyListPage.routeName: (context) => const OrdersReadyListPage(),
        PrinterHomePage.routeName: (context) => const PrinterHomePage(),
        AddOrderOfflinePage.routeName: (context) {
          // Extract the arguments
          final args = ModalRoute.of(context)?.settings.arguments;
          String? requestId;
          Map<String, dynamic>? customerInfo;
          Map<String, dynamic>? areaInfo;

          if (args is Map<String, dynamic>) {
            requestId = args['requestId'] as String?;
            customerInfo = args['customerInfo'] as Map<String, dynamic>?;
            areaInfo = args['areaInfo'] as Map<String, dynamic>?;
          }

          return AddOrderOfflinePage(
            requestId: requestId,
            customerInfo: customerInfo,
            areaInfo: areaInfo,
          );
        },
        OfflineOrdersListPage.routeName:
            (context) => const OfflineOrdersListPage(),
        InvoicePage.routeName: (context) {
          // Extract InvoiceData from arguments if available
          final args = ModalRoute.of(context)?.settings.arguments;

          if (args is InvoiceData) {
            return InvoicePage(invoiceData: args);
          } else if (args is Map<String, dynamic>) {
            final invoiceData = args['invoiceData'] as InvoiceData?;
            final isPreInvoice = args['isPreInvoice'] as bool? ?? false;
            return InvoicePage(
              invoiceData: invoiceData,
              isPreInvoice: isPreInvoice,
            );
          }

          return const InvoicePage();
        },
        AddOrderPage.routeName: (context) {
          // Extract arguments
          final args = ModalRoute.of(context)?.settings.arguments;
          String? requestId;
          Map<String, dynamic>? customerInfo;
          Map<String, dynamic>? areaInfo;

          if (args is Map<String, dynamic>) {
            requestId = args['requestId'] as String?;
            customerInfo = args['customerInfo'] as Map<String, dynamic>?;
            areaInfo = args['areaInfo'] as Map<String, dynamic>?;
          }

          return AddOrderPage(
            requestId: requestId,
            customerInfo: customerInfo,
            areaInfo: areaInfo,
          );
        },
        CustomerListPage.routeName: (context) => const CustomerListPage(),
        OrderDetailScreen.routeName: (context) {
          // دریافت شناسه سفارش از آرگومان‌های مسیر
          final orderId = ModalRoute.of(context)?.settings.arguments as int;
          return OrderDetailScreen(orderId: orderId);
        },
      },
      home: const SplashScreen(),
      title: 'IranWash',
      debugShowCheckedModeBanner: false,
    );
  }
}
