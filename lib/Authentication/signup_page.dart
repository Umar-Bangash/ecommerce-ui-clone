import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/components/utils.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create an',
                style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff000000)),
              ),
              Text(
                'account!',
                style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff000000)),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
              ),
              TextFormField(
                decoration: fieldDecoration(
                    hintText: 'Username or Email',
                    prefixIcon: const Icon(
                      Icons.person,
                      color: Color(0xff676767),
                      size: 25,
                    )),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.03,
              ),
              TextFormField(
                obscureText: true,
                decoration: fieldDecoration(
                    hintText: 'Password',
                    suffixIcon: const Icon(
                      Icons.visibility,
                      color: Color(0xff676767),
                      size: 25,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color(0xff676767),
                      size: 25,
                    )),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.03,
              ),
              TextFormField(
                obscureText: true,
                decoration: fieldDecoration(
                    hintText: 'Confirm Password',
                    suffixIcon: const Icon(
                      Icons.visibility,
                      color: Color(0xff676767),
                      size: 25,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color(0xff676767),
                      size: 25,
                    )),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.015,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'By clicking the Register button, you agree \n to the public offer',
                    style: GoogleFonts.montserrat(
                        fontSize: 12, color: const Color(0xff575757)),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
              ),
              buildButton(buttonName: 'Create Account', function: () {}),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.07,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '- OR Continue with -',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xff575757)),
                  )
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.020,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    socialMedia(imagePath: 'lib/images/google.png'),
                    socialMedia(imagePath: 'lib/images/apple.png'),
                    socialMedia(imagePath: 'lib/images/facebook.png'),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.025,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'I Already Have an Account',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xff575757)),
                  ),
                  TextButton(
                      onPressed: () => Get.back(),
                      child: Text(
                        'Login',
                        style: GoogleFonts.montserrat(
                            fontSize: 14,
                            color: const Color(0xffF83758),
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                            decorationColor: const Color(0xffF83758)),
                      ))
                ],
              )
            ],
          ),
        ));
  }
}
