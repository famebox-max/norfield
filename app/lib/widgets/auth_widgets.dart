// Purpose: Pieces shared by the login and sign-up screens.
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.color = Colors.white, this.border = kOutline});
  final Widget child;
  final Color color, border;

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: color, border: Border.all(color: border), borderRadius: BorderRadius.circular(10)),
        child: Material(type: MaterialType.transparency, child: child),
      );
}

/// Label above an input, with an optional link on the right and help text below.
class Labeled extends StatelessWidget {
  const Labeled(this.label, this.child, {super.key, this.trailing, this.help});
  final String label;
  final String? help;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
            ?trailing,
          ]),
          const SizedBox(height: 6),
          child,
          if (help != null) Padding(padding: const EdgeInsets.only(top: 4), child: Text(help!, style: kSmall.copyWith(fontSize: 11))),
        ]),
      );
}
