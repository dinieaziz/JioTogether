import 'package:jio_together/models/singpass_user.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:jio_together/pages/common/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

const MYINFO_AUTH_BASE_URL = "http://localhost:3001/";

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _enabledButtons = true;
  @override
  void initState() {
    super.initState();
    _enabledButtons = true;
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    // Your async logic here
    String? userId = await isLoggedIn();

    if (userId != null) {
      // TODO: Check role here

      final role = 2; // 1 for general user, 2 for admin

      // Navigate to the
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
            builder: (context) =>
                role == 1 ? const ActivityListPage() : const DashboardPage()),
        (Route<dynamic> route) => false,
      );
    }
    print('Async function has completed.');
  }

  void _launchURL(BuildContext context) async {
    final theme = Theme.of(context);
    // Present the dialog to the user
    try {
      final result = await FlutterWebAuth2.authenticate(
          url: MYINFO_AUTH_BASE_URL, callbackUrlScheme: "jiotogether");

      // Extract token from resulting url
      final authCode = Uri.parse(result).queryParameters['authCode'];
      final sid = Uri.parse(result).queryParameters['sid'];

      if (authCode != null && sid != null) {
        final response = await http.post(
          Uri.parse('${MYINFO_AUTH_BASE_URL}getPersonData'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(<String, String>{
            'authCode': authCode,
            'sid': sid,
          }),
        );

        final user = SingpassUser.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);

        print("name: " + user.name.value);
        print("nric: " + user.uinfin.value);
        print("dob:" + user.dob.value);
        print("email: " + user.email.value);
        print("race: " + user.race.desc);
        print("sex: " + user.sex.desc);
        print("nationality: " + user.nationality.desc);
        print("mobileno: " + user.mobileno.nbr.value);
        print("area code: " + user.mobileno.areacode.value);
        print("country: " + user.regadd.country.desc);
        print("unit: " + user.regadd.unit.value);
        print("street: " + user.regadd.street.value);
        print("block: " + user.regadd.block.value);
        print("postal: " + user.regadd.postal.value);
        print("floor: " + user.regadd.floor.value);
        print("building: " + user.regadd.building.value);
        print("housing type: " + user.housingtype.desc);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> _handleLogin() async {
    // TODO: Implement login logic

    // Disable buttons while processing
    setState(() {
      _enabledButtons = false;
    });

    // Simulate a network request

    // Temporary user ID
    final String userId = "66dab1d47aa8b2011cdb61ce";

    // Store the user ID in the app shared preferences
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('userid', userId);

    int role = 2; // 1 for general user, 2 for admin

    // Navigate to the home page based on user's role
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
          builder: (context) =>
              role == 1 ? const ActivityListPage() : const DashboardPage()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed
    _usernameController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Stack(children: <Widget>[
            Image.asset(
              "assets/splash_background.gif",
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: Opacity(
                opacity: 0.6,
                child: Container(
                  color: const Color(0xFF000000),
                ),
              ),
            ),
          ]),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 150.0),
              Center(
                child: Text(
                  "JioTogether",
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              const SizedBox(height: 50.0),
              Container(
                height: MediaQuery.of(context).size.height - 316,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(36),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(4, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 50.0, top: 24.0),
                      child: Text(
                        "Log In",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 50, vertical: 24),
                          child: Form(
                            key: _formKey,
                            autovalidateMode: AutovalidateMode.disabled,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                TextFormField(
                                  controller: _usernameController,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your username';
                                    }
                                    return null;
                                  },
                                  cursorColor:
                                      Theme.of(context).colorScheme.onPrimary,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                  decoration: InputDecoration(
                                    constraints:
                                        const BoxConstraints(minHeight: 64),
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color(0xFFAEAEAE)),
                                    fillColor: const Color(0xFFFFFFFF),
                                    filled: true,
                                    hintText: 'Username',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: Colors.red,
                                        width: 0,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 8.0, bottom: 24.0),
                                  child: TextFormField(
                                    controller: _passwordController,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your password';
                                      }
                                      return null;
                                    },
                                    cursorColor:
                                        Theme.of(context).colorScheme.primary,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      constraints:
                                          const BoxConstraints(minHeight: 64),
                                      helperText: " ",
                                      hintStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: const Color(0xFFAEAEAE),
                                          ),
                                      fillColor: const Color(0xFFFFFFFF),
                                      filled: true,
                                      hintText: 'Password',
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          width: 0,
                                          style: BorderStyle.none,
                                        ),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                          color: Colors.red,
                                          width: 0,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 50.0,
                                    child: ElevatedButton(
                                      onPressed: _enabledButtons
                                          ? () {
                                              if (_formKey.currentState!
                                                  .validate()) {
                                                _handleLogin();
                                              }
                                            }
                                          : null,
                                      style: ElevatedButton.styleFrom(
                                        elevation: 5,
                                        backgroundColor:
                                            Theme.of(context).primaryColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: Text(
                                        "Enter",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  ),
                                ),
                                // Sign Up Button
                                SizedBox(
                                  width: double.infinity,
                                  height: 50.0,
                                  child: ElevatedButton(
                                    onPressed: _enabledButtons
                                        ? () => {
                                              _formKey.currentState?.reset(),
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const RegisterPage(),
                                                ),
                                              )
                                            }
                                        : null,
                                    style: ElevatedButton.styleFrom(
                                      elevation: 5,
                                      backgroundColor: const Color(0xFFFFFFFF),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "Create an Account",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                          ),
                                    ),
                                  ),
                                ),

                                SizedBox(
                                  width: double.infinity,
                                  height: 90.0,
                                  child: IconButton(
                                      icon: SvgPicture.asset(
                                        'assets/myinfo.svg',
                                      ),
                                      onPressed: () => _launchURL(context)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
