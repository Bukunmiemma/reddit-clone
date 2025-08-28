import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_clone/core/constants/constants.dart';
import 'package:reddit_clone/theme/feautures/auth/controller/auth_controller.dart';
import 'package:reddit_clone/theme/pallete.dart';

// Firebase_core, firebase_auth, cloud_firestore, firebase_storage,google_sign_in, flutter_riverpod
// for ios go to podfile and umcomment platform: ios
//248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com
// widget ref allows widget to interact with other providers
// Provider ref allows provider to interact with provider
class SignInButton extends ConsumerWidget {
  const SignInButton({super.key});
  void signInWithGoogle(WidgetRef ref) {
    ref.read(authControllerProvider).signInWithGoogle();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: ElevatedButton.icon(
        onPressed: () => signInWithGoogle(ref),
        icon: Image.asset(Constants.googlePath, width: 35),
        label: const Text(
          'Continue with Google',
          style: TextStyle(fontSize: 18),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Pallete.greyColor,
          minimumSize: Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
