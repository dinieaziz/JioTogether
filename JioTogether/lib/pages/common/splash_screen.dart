import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:jio_together/pages/common/login.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({Key key = const Key('defaultKey')}) : super(key: key);

  @override
  State<OnboardingPage> createState() {
    return _OnboardingPageState();
  }
}

class _OnboardingPageState extends State<OnboardingPage> {
  void showLanguageSelector(
      {required BuildContext context, required Widget child}) {
    showCupertinoModalPopup<String>(
        context: context,
        builder: (BuildContext context) => child).then((String? value) {
      if (value != null) changeLocale(context, value);
    });
  }

  void _onActionSheetPress(BuildContext context) {
    showLanguageSelector(
      context: context,
      child: CupertinoActionSheet(
        title: Text(translate('language.selection.title')),
        message: Text(translate('language.selection.message')),
        actions: <Widget>[
          CupertinoActionSheetAction(
            child: Text(translate('language.name.en')),
            onPressed: () => Navigator.pop(context, 'en_SG'),
          ),
          CupertinoActionSheetAction(
            child: Text(translate('language.name.zh')),
            onPressed: () => Navigator.pop(context, 'zh_SG'),
          ),
          CupertinoActionSheetAction(
            child: Text(translate('language.name.ms')),
            onPressed: () => Navigator.pop(context, 'ms_SG'),
          ),
          CupertinoActionSheetAction(
            child: Text(translate('language.name.ta')),
            onPressed: () => Navigator.pop(context, 'ta_SG'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: Text(translate('button.cancel')),
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context, null),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var localizationDelegate = LocalizedApp.of(context).delegate;

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Stack(fit: StackFit.expand, children: <Widget>[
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
          Center(
            child: Container(
              padding: const EdgeInsets.only(bottom: 140),
              child: Text(
                'JioTogether',
                style: Theme.of(context).textTheme.displayLarge,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 30),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    translate('language.form.message'),
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontSize: 18),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 12),
                    width: double.infinity,
                    child: CupertinoButton(
                      color: Colors.white,
                      child: Text(
                          translate(
                              'language.name.${localizationDelegate.currentLocale.languageCode}'),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: Theme.of(context).primaryColor)),
                      onPressed: () => _onActionSheetPress(context),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 16),
                    height: 70,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        )
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        translate('language.form.submit'),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}
