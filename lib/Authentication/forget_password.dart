import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/Pages/getstarted_page.dart';
import 'package:stylish/components/utils.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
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
                'Forgot',
                style: GoogleFonts.montserrat(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff000000)),
              ),
              Text(
                'Password!',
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
                height: MediaQuery.of(context).size.height * 0.015,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    '* We will send you a message to set or reset\n your new password',
                    style: GoogleFonts.montserrat(
                        fontSize: 12, color: const Color(0xff575757)),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.06,
              ),
              buildButton(
                  buttonName: 'Submit',
                  function: () => Get.to(const GetStartedPage())),
            ],
          ),
        ));
  }
}
