// ignore_for_file: unnecessary_null_comparison

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:instagram_clone_flutter/resources/storage_methods.dart';


class AuthMethods {
  final FirebaseAuth _auth=FirebaseAuth.instance;
  final FirebaseFirestore _firestore=FirebaseFirestore.instance;

  //Sign up

  Future<String> signUpUser({
    required String email,
    required String password,
    required String username,
    required String bio,
    required Uint8List file,
  }) async{
    String res="Error Occurred";
    String photoUrl='';

    try{
      if(email.isNotEmpty && username.isNotEmpty && password.isNotEmpty && bio.isNotEmpty){
        UserCredential cred= await _auth.createUserWithEmailAndPassword(email: email, password: password);

        print(cred.user!.uid);

        String photoUrl=await StorageMethods().uploadImageToStorage('profilePics', file, false);


        //add user to db
        await _firestore.collection('users').doc(cred.user!.uid).set({
          'username':username,
          'uid':cred.user!.uid,
          'email':email,
          'bio':bio,
          'followers':[],
          'following':[],
          'photoUrl':photoUrl
        });
        res="success";
      }

    }catch(err){
      res=err.toString();
    }
    return res;
  }
}