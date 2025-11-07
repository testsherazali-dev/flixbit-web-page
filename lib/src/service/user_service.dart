import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flixbit/src/models/user_model.dart';
import 'package:flutter/cupertino.dart';

import '../res/firebase_constants.dart';

class UserService {
  static Future<UserModel?> getUserByID({required String sellerID})async {
    try{
      DocumentSnapshot  doc = await FirebaseFirestore.instance.collection(FirebaseConstants.sellersCollection).doc(sellerID).get();
      if(doc.exists){
        return UserModel.fromMap(doc.data() as Map<String,dynamic>);
      }
    }catch(e){
      debugPrint("Error while creating seller account: ${e.toString()}");
    }

    return null;
  }
}