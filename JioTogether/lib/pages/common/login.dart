import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:jio_together/pages/common/register.dart';
import 'package:flutter/material.dart';
import 'package:jio_together/services/auth_service.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'dart:async';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordHidden = true;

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
    ClientChannel channel = await createUserChannel();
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
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  role == 1 ? const ActivityListPage() : const DashboardPage()),
          (Route<dynamic> route) => false,
        );
      }
    }
  }

  Future<void> _handleLogin() async {
    // Disable buttons while processing
    setState(() {
      _enabledButtons = false;
    });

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

        if (mounted) {
          if (role == 2) {
            // Only english
            changeLocale(context, 'en_SG');
          }

          // Navigate to the home page based on user's role
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (context) => role == 1
                    ? const ActivityListPage()
                    : const DashboardPage()),
            (Route<dynamic> route) => false,
          );
        }
      } catch (e) {
        // Show general dialog for login failure

        if (mounted) {
          await showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              title: Text(translate('login.form.dialog.fail.title'),
                  style: Theme.of(context).textTheme.bodyLarge),
              content: Text(
                translate('login.form.dialog.fail.message'),
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.onPrimary),
              ),
              actions: [
                TextButton(
                  child: const Text("OK"),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        }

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
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Material(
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
                          translate('login.title'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      Expanded(
                          child: Scaffold(
                        backgroundColor: Colors.transparent,
                        body: SingleChildScrollView(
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
                                    textInputAction: TextInputAction.next,
                                    controller: _usernameController,
                                    padding: const EdgeInsets.all(0.0),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return translate(
                                            'login.form.error.username');
                                      }
                                      return null;
                                    },
                                    hintText: translate('login.form.username'),
                                  ),
                                  TextInput(
                                    controller: _passwordController,
                                    padding: const EdgeInsets.only(
                                        top: 8.0, bottom: 24.0),
                                    obscureText: _isPasswordHidden,
                                    togglePassword: true,
                                    toggle: () {
                                      setState(() {
                                        _isPasswordHidden = !_isPasswordHidden;
                                      });
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return translate(
                                            'login.form.error.password');
                                      }
                                      return null;
                                    },
                                    hintText: translate('login.form.password'),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 12.0),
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
                                          translate('button.enter'),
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
                                        backgroundColor:
                                            const Color(0xFFFFFFFF),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: Text(
                                        translate('button.createaccount'),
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

                                  const SizedBox(
                                    height: 200,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      )),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
