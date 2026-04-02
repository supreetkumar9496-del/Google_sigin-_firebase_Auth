import 'package:demo_2/Homepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  FirebaseAuth auth = FirebaseAuth.instance;
 void continueWithGoogle() async{
   String webClientId = "257185178202-tbtcb5pa17kgrfait374a81v6oagv68t.apps.googleusercontent.com";
   try {
     GoogleSignIn signIn = GoogleSignIn.instance;
     await signIn.initialize(serverClientId: webClientId);
     GoogleSignInAccount account = await signIn.authenticate();
     GoogleSignInAuthentication googleAuth = account.authentication;
     final credential = GoogleAuthProvider.credential(
       idToken: googleAuth.idToken
     );


     await auth.signInWithCredential(credential);
     Navigator.pushAndRemoveUntil(context,
         MaterialPageRoute(builder: (context) => Homepage()
         ), (value) => false
         );
   }catch(e){
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
   }
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Google Sign In"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (()=>continueWithGoogle()),
            child: Padding(padding: EdgeInsets.all(8.0),
              child: Text('Sign In with Google',style: TextStyle(fontSize: 25),),
            )
        ),
      ),
    );
  }
}
