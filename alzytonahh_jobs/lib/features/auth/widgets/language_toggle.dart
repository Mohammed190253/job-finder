import 'package:flutter/material.dart';

class LanguageToggle extends StatelessWidget {
  final bool isEnglish;
  final void Function() onToggle;
  const LanguageToggle({super.key, required this.isEnglish, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onToggle,
        child: Container(
          width: 90,
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(22),
          ),
          child: Stack(
            children: [
              AnimatedAlign(
                duration: const Duration(milliseconds: 250),
                alignment: isEnglish ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 35,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      isEnglish ? "EN" : "AR",
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "AR",
                      style: TextStyle(
                        color: !isEnglish ? Theme.of(context).primaryColor : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "EN",
                      style: TextStyle(
                        color: isEnglish ? Theme.of(context).primaryColor : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
