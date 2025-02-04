import 'package:flutter_translate/flutter_translate.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/common/emailTextField.dart';
import 'package:jio_together/pages/common/register_interests.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key key = const Key('defaultKey')}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordHidden = true;

  Future<void> _continueRegister() async {
    {
      if (_formKey.currentState!.validate()) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RegisterInterestsPage(
              fullName: _fullNameController.text.trim(),
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            ),
          ),
        );
      }
    }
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
                fit: BoxFit.fill,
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
                const SizedBox(height: 40.0),
                Container(
                  height: MediaQuery.of(context).size.height - 242,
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
                        )
                      ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 32.0, left: 50.0),
                        child: Text(
                          translate("register.title"),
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
                                horizontal: 50, vertical: 32),
                            child: Form(
                              key: _formKey,
                              autovalidateMode: AutovalidateMode.disabled,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  // Full name
                                  TextInput(
                                    textInputAction: TextInputAction.next,
                                    controller: _fullNameController,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return translate(
                                            "register.form.error.fullname");
                                      }
                                      return null;
                                    },
                                    hintText:
                                        translate("register.form.fullname"),
                                  ),

                                  // Email
                                  EmailTextField(onChangeCallback: (value) {
                                    setState(() {
                                      _emailController.text = value;
                                    });
                                  }),

                                  const SizedBox(height: 8.0),

                                  // Password
                                  TextInput(
                                    controller: _passwordController,
                                    obscureText: _isPasswordHidden,
                                    togglePassword: true,
                                    toggle: () {
                                      setState(() {
                                        _isPasswordHidden = !_isPasswordHidden;
                                      });
                                    },
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return translate(
                                            "register.form.error.password");
                                      }
                                      return null;
                                    },
                                    hintText:
                                        translate("register.form.password"),
                                  ),

                                  // Since we allow the user to toggle the password visibility, we don't need to check for password confirmation

                                  const SizedBox(height: 28.0),

                                  // Next button
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(bottom: 12.0),
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: 50.0,
                                      child: ElevatedButton(
                                        onPressed: _continueRegister,
                                        style: ElevatedButton.styleFrom(
                                          elevation: 5,
                                          backgroundColor:
                                              Theme.of(context).primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        child: Text(translate("button.next"),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium),
                                      ),
                                    ),
                                  ),
                                  // Pop nav stack back to login button
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50.0,
                                    child: ElevatedButton(
                                      onPressed: () => Navigator.pop(context),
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
                                        translate("button.login"),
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
                                  const SizedBox(height: 200.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ))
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
