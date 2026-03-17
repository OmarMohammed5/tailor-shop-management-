import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/core/data/repo/customer_repositry.dart';
import 'package:tafseel_app/core/routing/app_router.dart';
import 'package:tafseel_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:tafseel_app/features/auth/data/cubit/profile_cubit.dart';
import 'package:tafseel_app/firebase_options.dart';
import 'package:tafseel_app/tafseel_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              CustomerCubit(CustomerRepositry(FirebaseFirestore.instance)),
        ),
        BlocProvider(create: (context) => ProfileCubit()),
        BlocProvider(create: (context) => AuthCubit()),
      ],
      child: TafseelApp(appRouter: AppRouter()),
    ),
  );
}
