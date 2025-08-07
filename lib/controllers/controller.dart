

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:postmethod/service/api_service.dart';

class LoginController extends GetxController{
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();
  var isPasswordObscured = true.obs;
  var isLoading =false.obs;
  /*togglePasswordVisibility start here*/
void togglePasswordVisibility(){
  isPasswordObscured.value = !isPasswordObscured.value;
}
/*togglePasswordVisibility end here*/
  /*validateEmail start here*/
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Please enter an email address.';
    String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    if (!RegExp(emailPattern).hasMatch(value)) return 'Please enter a valid email address.';
    return null;
  }
/*validateEmail end here*/
  /*validatePassword start here*/
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password.';
    if (value.length < 6) return 'Password should be at least 6 characters long.';
    final passwordPattern = r'^[a-zA-Z0-9!@#\$%\^&\*\(\)]+$';
    if (!RegExp(passwordPattern).hasMatch(value)) return 'Password should contain valid characters.';
    return null;
  }
/*validatePassword end here*/
/*submitForm start here*/
  Future<void> submitForm() async {
  if(formKey.currentState!.validate()) return;
final email =loginEmailController.text.trim();
final password = loginPasswordController.text.trim();
isLoading.value=true;
try{
  final response =await ApiService.postData(endpoint: '/auth/login', data: {'email':email,'password':password});
  if(response.statusCode==200 || response.statusCode==201){
Get.snackbar('Login Successful', "Welcome back!",
  snackPosition: SnackPosition.TOP,
  backgroundColor: Colors.green,
  colorText: Colors.white,
);
  }
  else{
    Get.snackbar(
      'Login Failed',
      'Unexpected response: ${response.statusCode}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }
}
    catch(e){
  Get.snackbar('Error', e.toString(),
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.red,
    colorText: Colors.white,
  );
    }
    finally{
  isLoading.value=false;
    }
}
/*submitForm end here*/
}