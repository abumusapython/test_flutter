import 'package:flutter/material.dart';

class AutoCompleteDemo extends StatelessWidget {
  const AutoCompleteDemo({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> suggetion = [
      'Flutter',
      'Python',
      'JavaScript',
      'Java',
      'Kotlin',
    ];
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Autocomplete(
            optionsBuilder: (textEditingValue) {
              if (textEditingValue.text == '') {
                return const Iterable<String>.empty();
              } else {
                List<String> matches = <String>[];
                matches.addAll(suggetion);
                matches.retainWhere(
                  (s) {
                    return s
                        .toLowerCase()
                        .contains(textEditingValue.text.toLowerCase());
                  },
                );
                return matches;
              }
            },
            onSelected: (option) {
              print(option);
            },
          ),
        ),
      ),
    );
  }
}
