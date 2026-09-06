import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:food_app/core/services/notification_service.dart';
import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/auth/presentation/screens/splach_screen.dart';
import 'package:food_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  debugPrint('========================================');
  debugPrint('Background Notification Received');
  debugPrint('Message ID: ${message.messageId}');
  debugPrint('Title: ${message.notification?.title}');
  debugPrint('Body: ${message.notification?.body}');
  debugPrint('Data: ${message.data}');
  debugPrint('========================================');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  final NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized ||
      settings.authorizationStatus == AuthorizationStatus.provisional) {
    final String? token = await messaging.getToken();

    debugPrint('========================================');
    debugPrint('🔥 FCM TOKEN:');
    debugPrint(token);
    debugPrint('========================================');
  } else {
    debugPrint('Notification Permission NOT Granted');
  }

  await dotenv.load(fileName: '.env');

  final supabaseUrl = dotenv.env['SUPABASE_URL'];
  final supabaseKey = dotenv.env['SUPABASE_KEY'];

  if (supabaseUrl == null || supabaseUrl.isEmpty) {
    throw Exception('SUPABASE_URL is missing from .env');
  }

  if (supabaseKey == null || supabaseKey.isEmpty) {
    throw Exception('SUPABASE_KEY is missing from .env');
  }

  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

  setupServiceLocator();

  final notificationService = sl<NotificationService>();

  await notificationService.initialize();

  await notificationService.createNotificationChannel();

  sl<NotificationRepository>().onMessage.listen((RemoteMessage message) async {
    debugPrint('========================================');
    debugPrint('Foreground Notification Received');
    debugPrint('Message ID: ${message.messageId}');
    debugPrint('Title: ${message.notification?.title}');
    debugPrint('Body: ${message.notification?.body}');
    debugPrint('Data: ${message.data}');
    debugPrint('========================================');

    await notificationService.showNotification(
      title: message.notification?.title ?? 'Food App',
      body: message.notification?.body ?? '',
    );
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplachScreen(),
    );
  }
}
