import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

Map<String, bool> interests = {
  translate('interests.interests.cooking'): false,
  translate('interests.interests.sewing'): false,
  translate('interests.interests.taichi'): false,
  translate('interests.interests.swimming'): false,
  translate('interests.interests.chess'): false,
  translate('interests.interests.gardening'): false
};

class InterestPill extends StatefulWidget {
  final String interest;
  final void Function() onPressed;

  const InterestPill(
      {super.key, required this.interest, required this.onPressed});

  @override
  _InterestPillState createState() => _InterestPillState();
}

class _InterestPillState extends State<InterestPill> {
  bool _isChosen = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 16.0, bottom: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: ElevatedButton(
        onPressed: () => {
          widget.onPressed(),
          setState(() => _isChosen = !_isChosen),
        },
        style: ElevatedButton.styleFrom(
          elevation: 5,
          backgroundColor: _isChosen ? const Color(0xFFF32828) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        ),
        child: Text(
          widget.interest,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: _isChosen
                    ? const Color(0xFFF6F5F8)
                    : Theme.of(context).colorScheme.primary,
              ),
        ),
      ),
    );
  }
}

class RegisterInterestsPage extends StatefulWidget {
  final String fullName;
  final String email;
  final String password;

  const RegisterInterestsPage({
    Key key = const Key('defaultKey'),
    required this.fullName,
    required this.email,
    required this.password,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() => _RegisterInterestsPageState();
}

class _RegisterInterestsPageState extends State<RegisterInterestsPage> {
  final _popupFormKey = GlobalKey<FormState>();

  final _scrollController = ScrollController();
  final _referralController = TextEditingController();
  final _contactController = TextEditingController();
  final _dobController = TextEditingController();
  final _tagController = TextEditingController();

  bool _isRegistering = false;

  completeRegister(bool success, String? username) async {
    // Show dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Text(
          success
              ? translate("interests.form.submit.success", args: {
                  "username": username,
                })
              : translate("interests.form.submit.fail"),
        ),
        // content: const Text('You have successfully registered!'),
        actions: <Widget>[
          TextButton(
            onPressed: () => success
                ? {
                    setState(() {
                      _isRegistering = false;
                    }),
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ActivityListPage()),
                        (route) => false),
                  }
                : {
                    setState(() {
                      _isRegistering = false;
                    }),
                    Navigator.pop(context),
                  },
            child: Text(translate("button.ok")),
          ),
        ],
      ),
    );
  }

  Future<void> _handleRegister() async {
    if (!_popupFormKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isRegistering = true;
    });

    Navigator.pop(context);

    // Retrive selected interests

    List<String> selectedInterests = interests.entries
        .where((entry) => entry.value == true)
        .map((entry) => entry.key)
        .toList();

    // Create username
    String username = widget.fullName.split(' ').join('').toLowerCase();

    // First name is everything before the first space
    final String firstName = widget.fullName.split(' ')[0];

    String lastName = " ";
    // Last name is everything after the first space
    if (widget.fullName.split(' ').length > 1) {
      // If there is only one word in the name
      // Set the last name to be the same as the first name
      lastName = widget.fullName.split(' ').sublist(1).join(' ');
    }

    // Initialize the service
    ClientChannel channel = await createUserChannel();
    UserService userService = UserService(channel);

    // Create a request object for creating a user
    User userRequest = User()
      ..username = username
      ..firstname = firstName
      ..lastname = lastName
      ..dob = _dobController.text.trim()
      ..email = widget.email.trim()
      ..contact = _contactController.text.trim()
      ..password = widget.password.trim()
      ..role = 1 // Register should always be a general user
      ..points = 0
      ..referralid = _referralController.text.trim()
      ..interests.addAll(selectedInterests)
      ..description = '';
    try {
      // Call the createUser function
      ProtoUser newUser = await userService.createUser(userRequest);
      await setUserId(newUser.id);

      completeRegister(true, newUser.username);
    } catch (e) {
      // Handle the error
      completeRegister(false, null);
      print('Error creating user: $e');
    }
  }

  pickDate({required BuildContext context}) async {
    DateTime? pickedDate = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: const Color(0xFFBCF2BA),
                ),
            datePickerTheme: const DatePickerThemeData(
              backgroundColor: Color(0xFFEDF2F6),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
          child: child!,
        );
      },
      locale: Localizations.localeOf(context),
      context: context,
      initialDatePickerMode: DatePickerMode.year,
      lastDate: DateTime.now(),
      firstDate: DateTime(1930),
      initialDate: DateTime(1950),
    );
    if (pickedDate == null) return;
    _dobController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }

  _detailsPopup() async {
    await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              title: Text(translate('interests.form.title'),
                  style: Theme.of(context).textTheme.bodyLarge),
              content: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Form(
                    key: _popupFormKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        // Referral code
                        TextInput(
                          controller: _referralController,
                          padding: const EdgeInsets.only(top: 8.0),
                          validator: (value) {
                            return null;
                          },
                          hintText: translate("interests.form.referral"),
                        ),
                        TextInput(
                          controller: _contactController,
                          padding: const EdgeInsets.only(top: 8.0),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return translate('interests.form.error.contact');
                            }
                            return null;
                          },
                          hintText: translate('interests.form.contact'),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () => pickDate(context: context),
                            child: IgnorePointer(
                              child: TextFormField(
                                controller: _dobController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return translate(
                                        'interests.form.error.dob');
                                  }
                                  return null;
                                },
                                readOnly: true,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                decoration: InputDecoration(
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: const Color(0xFFAEAEAE)),
                                  fillColor: const Color(0xFFFFFFFF),
                                  filled: true,
                                  hintText: translate('interests.form.dob'),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      width: 0,
                                      style: BorderStyle.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 24.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: 50.0,
                            child: ElevatedButton(
                              onPressed: _handleRegister,
                              style: ElevatedButton.styleFrom(
                                elevation: 5,
                                backgroundColor: Theme.of(context).primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                  translate(
                                    "button.register",
                                  ),
                                  style:
                                      Theme.of(context).textTheme.bodyMedium),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ));
  }

  @override
  void dispose() {
    // Set all values in the map to false when the page is disposed
    interests.updateAll((key, value) => false);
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
                padding:
                    const EdgeInsets.only(top: 32.0, left: 50.0, right: 50.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text(
                        translate("interests.title"),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: Text(
                        translate("interests.message"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ),
                    SizedBox(
                      height: 200,
                      child: Scrollbar(
                          controller: _scrollController,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            scrollDirection: Axis.vertical,
                            padding: const EdgeInsets.all(0.0),
                            child: Column(children: [
                              Wrap(
                                  children: interests.entries
                                      .map((entry) => InterestPill(
                                          interest: entry.key,
                                          onPressed: () {
                                            setState(() {
                                              interests[entry.key] =
                                                  !interests[entry.key]!;
                                            });
                                          }))
                                      .toList()),
                              Row(children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.5,
                                  child: TextInput(
                                      controller: _tagController,
                                      validator: null,
                                    hintText: "Add interests",
                                  ),
                                ),
                                const Spacer(),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.15,
                                  height: 50.0,
                                  child: ElevatedButton(
                                    onPressed: !_isRegistering &&
                                            _tagController.text
                                                .trim()
                                                .isNotEmpty
                                        ? () {
                                            setState(() {
                                              interests[_tagController.text] =
                                                  false;
                                              _tagController.clear();
                                            });
                                          }
                                        : null,
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.all(0),
                                      elevation: 5,
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .tertiary,
                                    ),
                                  ),
                                ),
                              ]),
                              const SizedBox(height: 48),
                            ]),
                          )),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 24.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50.0,
                        child: ElevatedButton(
                          onPressed: !_isRegistering ? _detailsPopup : null,
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor: Theme.of(context).primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(translate("button.register"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: _isRegistering
                                        ? Theme.of(context).colorScheme.primary
                                        : const Color(0xFFFFFFFF),
                                  )),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50.0,
                        child: ElevatedButton(
                          onPressed: !_isRegistering
                              ? () => Navigator.pop(context)
                              : null,
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor: const Color(0xFFFFFFFF),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            translate("button.back"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
