import 'package:flutter/material.dart';

/// Pe ecran lat (varianta web, tabletă), comunitatea stă într-o coloană de
/// lățimea unui telefon mare, ca pe Instagram web: pozele nu se întind pe
/// tot ecranul. Pe telefon nu schimbă nimic.
class ReadableWidth extends StatelessWidget {
  const ReadableWidth({super.key, required this.child, this.maxWidth = 680});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      );
}
