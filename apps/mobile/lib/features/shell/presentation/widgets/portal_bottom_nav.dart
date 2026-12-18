import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import 'portal_destinations.dart';

/// Blueprint bottom navigation: thin top rule, square, accent bar on the
/// active item. Fits seven items on a 320 dp phone with ≥ 48 dp targets.
class PortalBottomNav extends StatelessWidget {
  const PortalBottomNav({super.key, required this.destinations, required this.currentIndex, required this.onSelect});

  final List<PortalDestination> destinations;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    // Labels stay legible but never push the bar taller than needed for large text.
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    return DecoratedBox(
      decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: ExaColors.divider))),
      child: SafeArea(
        top: false,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: scaler),
          child: Row(
            children: [
              for (var i = 0; i < destinations.length; i++)
                Expanded(child: _Item(destination: destinations[i], selected: i == currentIndex, onTap: () => onSelect(i))),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.destination, required this.selected, required this.onTap});
  final PortalDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? ExaColors.accent700 : ExaColors.neutral700;
    return Semantics(
      selected: selected,
      button: true,
      label: destination.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 58),
          // Sized by its content (never `Center`, which would stretch the bar
          // to the full height the Scaffold offers).
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (selected) const Positioned(top: 0, left: 6, right: 6, child: SizedBox(height: 2, child: ColoredBox(color: ExaColors.accent))),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(selected ? destination.selectedIcon : destination.icon, size: 22, color: color),
                    const SizedBox(height: 3),
                    // Long labels ("Timetable" on a 320 dp phone) shrink a little instead of clipping.
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        destination.label,
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(fontSize: 11, height: 1.2, color: color, fontWeight: selected ? FontWeight.w600 : FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
