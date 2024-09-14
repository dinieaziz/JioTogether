import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/models/singpass_user.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:jio_together/pages/common/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jio_together/services/auth_service.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/check_login.dart';
import 'dart:async';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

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

  Future<int> _getRole(userId) async {
    ClientChannel channel = await createChannel();
    final userService = UserService(channel);
    try {
      ProtoUser user = await userService.findOneUser(id: userId);

      return user.role;
    } catch (e) {
      print('Fetching user failed: $e');
    }
    return 0;
  }

  /* Check if user is logged in
  * If user is logged in, navigate to the appropriate page
  */

  Future<void> _checkLoginStatus() async {
    // Your async logic here
    String? userId = await getUserId();

    if (userId != null) {
      int role = await _getRole(userId.toString());

      if (role == 0) return;

      // Navigate to the
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
            builder: (context) =>
                role == 1 ? const ActivityListPage() : const DashboardPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  // MIGHT REMOVE
  static const MYINFO_AUTH_BASE_URL = "http://192.168.1.199:3001/";
  void _launchURL(BuildContext context) async {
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
    // Disable buttons while processing
    setState(() {
      _enabledButtons = false;
    });

    // // Temporary user ID
    // final String organiserId = "66dc4997d63ef44b17f0689a";
    // final String genuserId = "66dc499775c951f18419ddae";

    // // Store the user ID in the app shared preferences
    // await setUserId(genuserId);

    // int role = 1; // 1 for general user, 2 for admin

    // // Navigate to the home page based on user's role
    // Navigator.pushAndRemoveUntil(
    //   context,
    //   MaterialPageRoute(
    //       builder: (context) =>
    //           role == 1 ? const ActivityListPage() : const DashboardPage()),
    //   (Route<dynamic> route) => false,
    // );

    // return;

    createAuthChannel().then((channel) async {
      final authService = AuthService(channel);

      try {
        final authToken = await authService.login(
            _usernameController.text, _passwordController.text);

        // Store the user ID in the app shared preferences

        // Decode the token
        final jwt = JWT.verify(authToken.token, SecretKey('abangbongba'));

        // Access the userId from the token's payload
        final userId = jwt.payload['userId'];

        await setUserId(userId);

        // Get the user's role
        int role = await _getRole(userId);

        // Navigate to the home page based on user's role
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  role == 1 ? const ActivityListPage() : const DashboardPage()),
          (Route<dynamic> route) => false,
        );
      } catch (e) {
        // Show general dialog for login failure
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: Theme.of(context).colorScheme.secondary,
            title: Text('Login Failed 😔',
                style: Theme.of(context).textTheme.bodyLarge),
            content: Text(
              "Unable to login. Please try again.",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
            actions: [
              TextButton(
                child: Text("OK"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );

        print('Login failed: $e');
        // Show error message
      } finally {
        // Enable buttons after processing
        setState(() {
          _enabledButtons = true;
        });
      }
    });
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
                                TextInput(
                                  controller: _usernameController,
                                  padding: const EdgeInsets.all(0.0),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your username';
                                    }
                                    return null;
                                  },
                                  hintText: 'Username',
                                ),
                                TextInput(
                                  controller: _passwordController,
                                  padding: const EdgeInsets.only(
                                      top: 8.0, bottom: 24.0),
                                  obscureText: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                  hintText: 'Password',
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

                                const SizedBox(
                                  height: 200,
                                )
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
