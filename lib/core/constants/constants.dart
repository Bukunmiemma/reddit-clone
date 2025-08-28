class Constants {
  static const logoPath = 'assets/images/reddit.png';
  static const loginEmotePath = 'assets/images/loginEmote.png';
  static const googlePath = 'assets/images/google.png';
  static const bannerDefault =
      'https://thumbs.dreamstime.com/b/abstract-stained-pattern-rectangle-background-blue-sky-over-fiery-red-orange-color-modern-painting-art-watercolor-effe-texture-123047399.jpg';
  static const avatarDefault =
      'https://external-preview.redd.it/5kh5OreeLd85QsqYO1Xz_4XSLYwZntfjqou-8fyBFoE.png?auto=webp&s=dbdabd04c399ce9c761ff899f5d38656d1de87c2';
}




//  try {
//       final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate(
       
//       );

//       // Obtain the auth details from the request
//       final googleAuth = googleUser?.authentication;

//       // Create a new credential
//       final credential = GoogleAuthProvider.credential(
//         idToken: googleAuth?.idToken,
//       );

//       // Once signed in, return the UserCredential
//       UserCredential userCredential = await _auth.signInWithCredential(
//         credential,
//       );
//       //   final GoogleSignIn _googleSignIn = GoogleSignIn.standard(
//       //   scopes:[
//       //     'email'
//       //   ],
//       //   clientId: "248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com"
//       //  );

//       print(userCredential.user?.email);
//     } catch (e) {
//       print(e);
//     }




// GoogleAuthProvider googleProvider = GoogleAuthProvider();

      // googleProvider.addScope(
      //   'https://www.googleapis.com/auth/contacts.readonly',
      // );

      // scopes:
      // ['email', 'profile'];
      // serverClientId:
      // '248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com';
      // googleProvider.setCustomParameters({
      //   'scopes': ['email', 'profile'],
      //   'serverClientId':
      //       '248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com',
      // });

      //      _googleSignIn.initialize(
      //     serverClientId: <'248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com'>
      //  ),
      // final GoogleSignInAccount result = await _googleSignIn.authenticate();
      // final googleKey = result.authentication;
      // final GoogleSignInClientAuthorization? authorization = await result
      //     .authorizationClient
      //     .authorizationForScopes(scopes);

      // await _googleSignIn.initialize(
      //   serverClientId:
      //       '248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com',
      // );