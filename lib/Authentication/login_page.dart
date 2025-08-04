import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/Authentication/forget_password.dart';
import 'package:stylish/Authentication/signup_page.dart';
import 'package:stylish/components/utils.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isShow = true;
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
                'Welcome',
                style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff000000)),
              ),
              Text(
                'Back!',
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
                obscureText: isShow,
                decoration: fieldDecoration(
                    hintText: 'Password',
                    suffixIcon: IconButton(
                        onPressed: () => setState(() {
                              isShow = !isShow;
                            }),
                        icon: isShow
                            ? const Icon(Icons.visibility_off)
                            : const Icon(Icons.visibility)),
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: Color(0xff676767),
                      size: 25,
                    )),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () => Get.to(const ForgetPassword()),
                      child: Text(
                        'Forget Password?',
                        style: GoogleFonts.montserrat(
                            fontSize: 12, color: const Color(0xffF83758)),
                      ))
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
              ),
              buildButton(buttonName: 'Login', function: () {}),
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
                    'Create An Account',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xff575757)),
                  ),
                  TextButton(
                      onPressed: () => Get.to(const SignUpPage()),
                      child: Text(
                        'Sign Up',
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
