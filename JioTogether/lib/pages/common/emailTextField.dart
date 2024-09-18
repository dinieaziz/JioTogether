// Email suffix addresses
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';

const defaultEmailTipData = [
  "@gmail.com",
  "@yahoo.com",
  "@hotmail.com",
  "@icloud.com",
  "@aol.com",
  "@outlook.com",
  "@live.com",
  "@mac.com",
  "@msn.com",
  "@zoho.com",
  "@mail.com",
  "@fastmail.com",
  "@protonmail.com",
];

class EmailTextField extends StatefulWidget {
  final String? value;
  final ValueChanged<String> onChangeCallback;
  final VoidCallback? onFocusChangeCallback;

  const EmailTextField({
    this.value,
    required this.onChangeCallback,
    this.onFocusChangeCallback,
    super.key,
  });

  @override
  State<StatefulWidget> createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {
  TextEditingController textEditController = TextEditingController();
  FocusNode focusNode = FocusNode();
  String emailSuffix = '';
  List<String> defaultEmailSuf = [];
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();

  @override
  void initState() {
    super.initState();
    textEditController.value = TextEditingValue(
      text: widget.value ?? '',
      selection: TextSelection.collapsed(offset: widget.value?.length ?? 0),
    );
    focusNode.addListener(() {
      if (!focusNode.hasFocus) {
        _hideOverlay();
        if (widget.onFocusChangeCallback != null) {
          widget.onFocusChangeCallback!();
        }
      }

      setState(() {});
    });
  }

  bool _isValidEmail(String email) {
    final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  @override
  void didUpdateWidget(covariant EmailTextField oldWidget) {
    if (widget.value != null &&
        widget.value != "" &&
        textEditController.value.text != widget.value) {
      textEditController.value = TextEditingValue(
        text: widget.value ?? '',
        selection: TextSelection.collapsed(offset: widget.value?.length ?? 0),
      );
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    textEditController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CompositedTransformTarget(
          link: _layerLink,
          child: TextFormField(
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return translate("register.form.error.email");
              } else if (!_isValidEmail(value)) {
                return translate("register.form.error.validemail");
              }
              return null;
            },
            enabled: true,
            inputFormatters: [
              FilteringTextInputFormatter.deny(
                  RegExp(r"\s")), // Use regex to disallow entering spaces.
            ],
            controller: textEditController,
            // Controls the text being edited in the current TextField.
            focusNode: focusNode,

            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
            textAlignVertical: TextAlignVertical.center,
            // Vertical alignment of the text.
            buildCounter: (BuildContext context,
                    {int? currentLength, int? maxLength, bool? isFocused}) =>
                null,
            // This property takes a function that can be used to create a custom character counter. Returning null here indicates that the counter will not be displayed.
            decoration: InputDecoration(
              hintText: translate("register.form.email"),
              counterText: '',
              counterStyle: const TextStyle(fontSize: 0),
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: const Color(0xFFAEAEAE)),
              fillColor: const Color(0xFFFFFFFF),
              filled: true,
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
            // Sets the style of the input text.
            onChanged: (value) {
              // Callback function when the text changes.
              _updateEmailTipListData(
                  value); // Custom function to update the email suggestion list data.
              if (defaultEmailSuf.isNotEmpty) {
                // If defaultEmailSuf is not empty, display the overlay.
                _showOverlay(); // Custom function to show the overlay.
              } else {
                _hideOverlay(); // Custom function to hide the overlay.
              }
              widget.onChangeCallback(textEditController
                  .text); // Pass the changed value through the callback.
            },
          ),
        ),
        _buildClearBtn()
      ],
    );
  }

  Positioned _buildClearBtn() {
    return Positioned(
        top: 0,
        right: 5,
        bottom: 0,
        child: Container(
          color: Colors.transparent,
          width: 40,
          child: IconButton(
            icon: updateRightImage(),
            onPressed: () {
              textEditController.clear(); // Clears all input
              _updateEmailTipListData('');
              _hideOverlay();
              widget.onChangeCallback('');
            },
          ),
        ));
  }

  updateRightImage() {
    return const Icon(
      Icons.clear,
      size: 18,
      color: Color(0xff999999),
    );
  }

  void _showOverlay() {
    _hideOverlay();
    if (_overlayEntry == null) {
      RenderBox renderBox = context.findRenderObject() as RenderBox;
      Size overlaySize = renderBox.size;
      Size screenSize = MediaQuery.of(context).size;
      double screenWidth = screenSize.width;
      _overlayEntry = OverlayEntry(
        builder: (context) => Positioned(
          width: overlaySize.width,
          height:
              defaultEmailSuf.length > 5 ? 300 : defaultEmailSuf.length * 55,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: Offset(0.0, overlaySize.height + 5.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 0.5, color: const Color(0xff999999)),
                borderRadius: const BorderRadius.all(Radius.circular(6)),
              ),
              child: Material(
                color: Colors.white,
                elevation: 12.0,
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: screenWidth,
                    maxWidth: screenWidth,
                    minHeight: 0,
                    maxHeight: 300,
                  ),
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    removeBottom: true,
                    child: ListView.separated(
                      itemCount: defaultEmailSuf.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            defaultEmailSuf[index],
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          onTap: () {
                            setState(() {
                              emailSuffix = defaultEmailSuf[index];
                              textEditController.value = TextEditingValue(
                                text: emailSuffix,
                                selection: TextSelection.collapsed(
                                    offset: emailSuffix.length),
                              );

                              widget.onChangeCallback(textEditController.text);
                              _hideOverlay();
                            });
                          },
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Container(
                            height: 1, color: const Color(0xfff5f5f5));
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      Overlay.of(context).insert(_overlayEntry!);
    }
  }

  void _hideOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }

  void _updateEmailTipListData(String inputValue) {
    final currentValue = inputValue;
    //1. If does not contain "@", then it's "input box content + email suggestion";
    if (!currentValue.contains("@")) {
      setState(() {
        defaultEmailSuf = defaultEmailTipData.map((e) {
          return "$currentValue$e";
        }).toList();
      });
      return;
    }
    if (currentValue.contains(".com")) {
      setState(() {
        defaultEmailSuf = [];
      });
      return;
    }
    String username = currentValue.substring(0, currentValue.indexOf('@'));
    String domain = currentValue.substring(currentValue.indexOf('@') + 1);

    //2. If contains "@", and there's no content after it, then show all,
    if (domain.isEmpty) {
      setState(() {
        defaultEmailSuf = defaultEmailTipData.map((res) {
          return "$username$res";
        }).toList();
      });
    } else {
      setState(() {
        List<String> allData =
            defaultEmailTipData.map((resutl) => "$username$resutl").toList();
        List<String> result = allData.where((element) {
          return element.startsWith(currentValue);
        }).toList();
        defaultEmailSuf = result;
      });
    }
  }
}
