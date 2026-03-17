// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:tafseel_app/features/auth/data/cubit/profile_cubit.dart';

// part 'auth_state.dart';

// class AuthCubit extends Cubit<AuthState> {
//   AuthCubit() : super(AuthInitial()) {
//     _checkCurrentUser();
//   }

//   //// Check user
//   void _checkCurrentUser() {
//     final user = FirebaseAuth.instance.currentUser;
//     if (user != null && !isClosed) {
//       emit(
//         LoginSuccess(
//           uid: user.uid,
//           name: user.displayName ?? '',
//           email: user.email ?? '',
//         ),
//       );
//     }
//   }

//   ///// Sign up
//   Future<void> signUp({
//     required String name,
//     required String email,
//     required String password,
//   }) async {
//     if (!isClosed) emit(AuthLoading());

//     try {
//       // Create an Account
//       UserCredential userCredential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(
//             email: email.trim(),
//             password: password.trim(),
//           );

//       // Save data in  Firestore
//       await FirebaseFirestore.instance
//           .collection("users")
//           .doc(userCredential.user!.uid)
//           .set({
//             "name": name.trim(),
//             "email": email.trim(),
//             "createdAt": DateTime.now(),
//           });

//       //return the data success
//       if (!isClosed) {
//         emit(
//           SignupSuccess(
//             uid: userCredential.user!.uid,
//             name: name.trim(),
//             email: email.trim(),
//           ),
//         );
//       }
//     } on FirebaseAuthException catch (e) {
//       if (!isClosed) emit(AuthError(e.message ?? "Auth error"));
//     } catch (e) {
//       if (!isClosed) emit(AuthError("Network Connection Error"));
//     }
//   }

//   //// Login
//   Future<void> logIn({required String email, required String password}) async {
//     if (!isClosed) emit(AuthLoading());

//     try {
//       UserCredential userCredential = await FirebaseAuth.instance
//           .signInWithEmailAndPassword(
//             email: email.trim(),
//             password: password.trim(),
//           );

//       final user = userCredential.user;
//       if (user != null) {
//         final doc = await FirebaseFirestore.instance
//             .collection("users")
//             .doc(user.uid)
//             .get();

//         String name = "";
//         if (doc.exists) {
//           name = doc.data()?["name"] ?? "";
//         }

//         if (!isClosed) {
//           emit(
//             LoginSuccess(uid: user.uid, name: name, email: user.email ?? ''),
//           );
//         }
//       } else {
//         if (!isClosed) emit(AuthError("User not found"));
//       }
//     } on FirebaseAuthException catch (e) {
//       if (!isClosed) emit(AuthError(e.message ?? "Login failed"));
//     } catch (e) {
//       if (!isClosed) emit(AuthError("Unexpected error, check your connection"));
//     }
//   }

//   //// Logout
//   Future<void> logout(BuildContext context) async {
//     await FirebaseAuth.instance.signOut();

//     /// clear profile data
//     // ignore: use_build_context_synchronously
//     context.read<ProfileCubit>().clearUserProfile();
//     if (!isClosed) emit(AuthLoggedOut());
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/features/auth/data/cubit/profile_cubit.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial()) {
    _checkCurrentUser();
  }

  void _checkCurrentUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && !isClosed) {
      emit(
        LoginSuccess(
          uid: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
        ),
      );
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (!isClosed) emit(AuthLoading());
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      await FirebaseFirestore.instance
          .collection("users")
          .doc(userCredential.user!.uid)
          .set({
            "name": name.trim(),
            "email": email.trim(),
            "createdAt": DateTime.now(),
          });

      if (!isClosed) {
        emit(
          SignupSuccess(
            uid: userCredential.user!.uid,
            name: name.trim(),
            email: email.trim(),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!isClosed) emit(AuthError(e.message ?? "Auth error"));
    } catch (e) {
      if (!isClosed) emit(AuthError(e.toString()));
    }
  }

  Future<void> logIn({required String email, required String password}) async {
    if (!isClosed) emit(AuthLoading());
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: email.trim(),
            password: password.trim(),
          );

      final user = userCredential.user;
      if (user != null) {
        final doc = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();

        String name = "";
        if (doc.exists) {
          name = doc.data()?["name"] ?? "";
        }

        if (!isClosed) {
          emit(
            LoginSuccess(uid: user.uid, name: name, email: user.email ?? ''),
          );
        }
      } else {
        if (!isClosed) emit(AuthError("User not found"));
      }
    } on FirebaseAuthException catch (e) {
      if (!isClosed) emit(AuthError(e.message ?? "Login failed"));
    } catch (e) {
      if (!isClosed) emit(AuthError(e.toString()));
    }
  }

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    // ignore: use_build_context_synchronously
    context.read<ProfileCubit>().clearUserProfile();
    // ignore: use_build_context_synchronously
    context.read<CustomerCubit>().clearCustomers();

    if (!isClosed) emit(AuthLoggedOut());
  }
}
