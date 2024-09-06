import 'package:flutter/material.dart';

Map<String, bool> interests = {
  'Cooking': false,
  'Sewing': false,
  'Tai Chi': false,
  'Swimming': false,
  'Chess': false,
  'Gardening': false
};

class InterestPill extends StatefulWidget {
  final String interest;

  const InterestPill({Key? key, required this.interest}) : super(key: key);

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
          setState(() => _isChosen = !_isChosen),
          interests[widget.interest] = _isChosen,
        },
        style: ElevatedButton.styleFrom(
          elevation: 5,
          backgroundColor: _isChosen ? const Color(0xFF12263A) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        ),
        child: Text(
          widget.interest,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: _isChosen
                    ? Theme.of(context).colorScheme.onSecondary
                    : Theme.of(context).colorScheme.onPrimary,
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
  final _scrollController = ScrollController();
  final _referralController = TextEditingController();

  Future<void> _handleRegister() async {
    // Retrive selected interests
    List<String> selectedInterests = interests.entries
        .where((entry) => entry.value) // Filter only where value is true
        .map((entry) => entry.key) // Extract the key (interest)
        .toList();

    // Create username
    String username = widget.fullName.split(' ').join('').toLowerCase();

    // TODO: Hash password

    // TODO: Format gRPC request
    // RegisterRequest request = RegisterRequest(
    //   username: username,
    //   email: widget.email,
    //   password: widget.password,
    //   refferalCode: _referralController.text,
    //   interests: selectedInterests,
    // );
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
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding:
                    const EdgeInsets.only(top: 200.0, bottom: 8.0, left: 50.0),
                child: Text(
                  "Interests",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 50.0, bottom: 8.0),
                child: Text(
                  "Click to select your favourite interests",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Expanded(
                child: Container(
                    height: MediaQuery.of(context).size.height - 236,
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
                    padding: const EdgeInsets.symmetric(
                        vertical: 50.0, horizontal: 50.0),
                    child: Container(
                      height: double.infinity,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(36),
                        ),
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 200,
                            child: Scrollbar(
                              controller:
                                  _scrollController, // <---- Here, the controller
                              thumbVisibility: true,
                              child: SingleChildScrollView(
                                controller: _scrollController,
                                scrollDirection: Axis.vertical,
                                padding: const EdgeInsets.all(0.0),
                                child: Wrap(
                                    children: interests.entries
                                        .map((entry) =>
                                            InterestPill(interest: entry.key))
                                        .toList()),
                              ),
                            ),
                          ),

                          // Referral code
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0),
                            child: SizedBox(
                              width: double.infinity,
                              height: 64,
                              child: TextField(
                                controller: _referralController,
                                cursorColor:
                                    Theme.of(context).colorScheme.onPrimary,
                                style: Theme.of(context).textTheme.bodyMedium,
                                obscureText: true,
                                decoration: InputDecoration(
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                  fillColor: const Color(0xFFFFFFFF),
                                  filled: true,
                                  hintText: 'Referral Code (optional)',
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
                          Padding(
                            padding: const EdgeInsets.only(top: 36.0),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50.0,
                              child: ElevatedButton(
                                onPressed: _handleRegister,
                                style: ElevatedButton.styleFrom(
                                  elevation: 5,
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text("Register",
                                    style:
                                        Theme.of(context).textTheme.bodyMedium),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50.0,
                              child: ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                style: ElevatedButton.styleFrom(
                                  elevation: 5,
                                  backgroundColor:
                                      Theme.of(context).colorScheme.secondary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  "Back",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              )
            ],
          )
        ],
      ),
    );
  }
}

//  Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: <Widget>[
//                             Padding(
//                               padding: const EdgeInsets.only(bottom: 20.0),
//                               child: SizedBox(
//                                 width: double.infinity,
//                                 height: 50.0,
//                                 child: ElevatedButton(
//                                   onPressed: _handleRegister,
//                                   style: ElevatedButton.styleFrom(
//                                     elevation: 5,
//                                     backgroundColor:
//                                         Theme.of(context).primaryColor,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(12),
//                                     ),
//                                   ),
//                                   child: Text("Register",
//                                       style: Theme.of(context)
//                                           .textTheme
//                                           .bodyMedium),
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               width: double.infinity,
//                               height: 50.0,
//                               child: ElevatedButton(
//                                 onPressed: () => Navigator.pop(context),
//                                 style: ElevatedButton.styleFrom(
//                                   elevation: 5,
//                                   backgroundColor:
//                                       Theme.of(context).colorScheme.secondary,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                 ),
//                                 child: Text(
//                                   "Back",
//                                   style: Theme.of(context)
//                                       .textTheme
//                                       .bodyMedium
//                                       ?.copyWith(
//                                         color: Theme.of(context)
//                                             .colorScheme
//                                             .onPrimary,
//                                       ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),