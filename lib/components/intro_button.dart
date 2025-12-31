import 'package:flutter/material.dart';

class IntroButton extends StatelessWidget {
  final void Function()? onTap;
  final Widget? child;

  const IntroButton({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Theme.of(context).colorScheme.primary,
        ),

        padding: const EdgeInsets.all(25.0),
          child: child
      ),
    );
  }
}
