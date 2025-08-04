import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/components/utils.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffffffff),
        title: Text(
          'Checkout',
          style:
              GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.098,
                    decoration: const BoxDecoration(
                      color: Color(0xff000000),
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipOval(
                          child: Image.asset(
                            'lib/images/person.png',
                            fit: BoxFit.cover,
                            height: MediaQuery.of(context).size.height * 0.098,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xffFFFFFF), width: 2)),
                            child: const Center(
                              child: Icon(
                                Icons.edit,
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                Text(
                  'Personal Details',
                  style: GoogleFonts.montserrat(
                      color: const Color(0xff000000),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                Text(
                  'Email Addreas',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'Email Addreas'),
                  ),
                ),
                Text(
                  'Password',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'Password'),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Change Password',
                      style: GoogleFonts.montserrat(
                          color: const Color(0xffF83758),
                          decoration: TextDecoration.underline,
                          decorationColor: const Color(0xffF83758)),
                    )
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                const Divider(
                  color: Color(0xffc8c8c8),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                Text(
                  'Bussiness Addreas Details',
                  style: GoogleFonts.montserrat(
                      color: const Color(0xff000000),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                Text(
                  'Pin Code',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'Enter PinCode'),
                  ),
                ),
                Text(
                  'City',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'City Name'),
                  ),
                ),
                Text(
                  'State',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'State Name'),
                  ),
                ),
                Text(
                  'Country',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'Country Name'),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                const Divider(
                  color: Color(0xffc8c8c8),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                Text(
                  'Bank Account Details',
                  style: GoogleFonts.montserrat(
                      color: const Color(0xff000000),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                Text(
                  'Bank Account Number',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration:
                        fieldDecoration(hintText: 'Bank Account Number'),
                  ),
                ),
                Text(
                  'Account Holder Numbers',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration:
                        fieldDecoration(hintText: 'Account Holder Number'),
                  ),
                ),
                Text(
                  'IFSC Code',
                  style: GoogleFonts.montserrat(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: TextFormField(
                    decoration: fieldDecoration(hintText: 'IFSC Code'),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                buildButton(buttonName: 'Save', function: () {})
              ],
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0xffFFFFFF),
    );
  }
}

InputDecoration fieldDecoration({String? hintText}) {
  return InputDecoration(
      hintText: hintText,
      hintStyle: GoogleFonts.montserrat(
          color: const Color.fromARGB(255, 151, 149, 149)),
      filled: true,
      fillColor: const Color(0xffFFFFFF),
      enabled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xffC8C8C8)),
      ));
}
