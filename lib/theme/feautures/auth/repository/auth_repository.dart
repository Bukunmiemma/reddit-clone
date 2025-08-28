import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:reddit_clone/core/constants/constants.dart';
import 'package:reddit_clone/core/constants/firebase_constants.dart';
import 'package:reddit_clone/core/providers/firebase_providers.dart';
import 'package:reddit_clone/models/user_model.dart';

//Use provider for AuthRepository
// We use providers globally we dont put them in classes
//they are immutable
//ref.read is used outside of the build context
final authRepositoryProvider = Provider(
  (ref) => AuthRepository(
    firestore: ref.read(firestoreProvider),
    auth: ref.read(authProvider),
    googleSignIn: ref.read(googleSignInProvider),
  ),
);

class AuthRepository {
  // They are private variables because we only want them to be called inside this class
  //they cannot be called outside of this class
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;
  AuthRepository({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
    required GoogleSignIn googleSignIn,
  }) : _auth = auth,
       _firestore = firestore,
       _googleSignIn = googleSignIn;

  CollectionReference get _users =>
      _firestore.collection(FirebaseConstants.usersCollection);

  void signInWithGoogle({
    String clientId =
        '248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com',
  }) async {
    // we will catch errors and throw them to the controller part
    // We then store the user data in the provider
    try {
      final googleSignIn = GoogleSignIn.instance;

      // 1) Initialize the plugin with your client ID (don’t pass it to authenticate).
      await googleSignIn.initialize(
        clientId: clientId,
        // serverClientId: '<your Web client ID if you need server auth code>',
      ); // v7 API

      // 2) Try lightweight first, then fall back to interactive sign-in.
      final account =
          (await googleSignIn.attemptLightweightAuthentication()) ??
          await googleSignIn
              .authenticate(); // scopeHint is a List<String> if you use it

      // 3) Get tokens (v7 exposes only idToken here).
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw FirebaseAuthException(
          code: 'missing-id-token',
          message: 'Google Sign-In did not return an ID token.',
        );
      }
      final googleAuth = await account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        // accessToken: googleAuth.accessToken,
      );

      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      print('Signed in: ${userCredential.user?.email}');
      // print(userCredential.user?.email);
      UserModel userModel;
      if (userCredential.additionalUserInfo!.isNewUser) {
        userModel = UserModel(
          name: userCredential.user!.displayName ?? 'No name',
          profilePic: userCredential.user!.photoURL ?? Constants.avatarDefault,
          banner: Constants.bannerDefault,
          uid: userCredential.user!.uid,
          isAuthenticated: true,
          karma: 0,
          awards: [],
        );
        await _users.doc(userCredential.user!.uid).set(userModel.toMap());
        // if the user is new, we are storing the users information in the database
      }
    } catch (e) {
      print(e);
    }
  }
}
