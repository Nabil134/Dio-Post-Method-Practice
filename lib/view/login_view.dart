import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:postmethod/controllers/controller.dart';

class LoginView extends StatelessWidget {
   LoginView({super.key});
   LoginController loginController = Get.put(LoginController(),);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Form(
        key:loginController.formKey,
        child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          /*first portion start here*/
          TextFormField(
            validator: loginController.validateEmail,
            controller: loginController.loginEmailController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email,color: Colors.teal,),
              hintText: "Enter Email Address",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  color: Color(0xFFD9D9D9),
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  color: Color(0xFFD9D9D9),
                  width: 1,
              ),
            ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide(
              color: Color(0xFFD9D9D9),
              width: 1,
            ),
          ),
          ),
          ),
          /*first portion end here*/
            const SizedBox(height: 20,),
            /*second portion start here*/
            Obx(
              ()=> TextFormField(
                validator: loginController.validatePassword,
                controller: loginController.loginPasswordController,
                obscureText: loginController.isPasswordObscured.value,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.password,color: Colors.teal,),
                  suffixIcon: IconButton(
                    highlightColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    icon: Icon(loginController.isPasswordObscured.value?
                    Icons.visibility:Icons.visibility_off,color: Colors.teal,),
                    onPressed: (){
                      loginController.togglePasswordVisibility();
                    },
                  ),
                  hintText: "Enter Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),
            /*second portion end here*/
            SizedBox(height: 20,),
            /*last portion start here*/
            Obx(
                ()=> ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize:  Size(Get.width, 50),
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: (){
                 loginController.isLoading.value?null: loginController.submitForm;
                }, child: loginController.isLoading.value?CircularProgressIndicator():Text('Login',style: TextStyle(
                color: Colors.white,
              ),),),
            ),
            /*last portion end here*/
        ],),
      ),),
    );
  }
}
