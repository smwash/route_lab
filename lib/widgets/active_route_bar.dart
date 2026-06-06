import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// Shows the *currently* active route, live. It listens to both the root
/// [RoutingController] and its [NavigationHistory] because `currentPath` is
/// stored on the history object and only notifies via `navigationHistory`, not
/// the router itself. No provider involved - the router is the source of truth.
class ActiveRouteBar extends StatelessWidget {
  const ActiveRouteBar({super.key});

  @override
  Widget build(BuildContext context) {
    final router = context.router.root;
    final history = router.navigationHistory;
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: Listenable.merge([router, history]),
      builder: (context, _) {
        history.rebuildUrl();
        final path = router.currentPath;
        final segments = path
            .split('/')
            .where((s) => s.isNotEmpty)
            .toList(growable: false);

        return Material(
          color: scheme.primary,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.my_location, size: 18, color: scheme.onPrimary),
                  const SizedBox(width: 10),
                  Text(
                    'Active route',
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (var i = 0; i < segments.length; i++) ...[
                            if (i > 0)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: scheme.onPrimary.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                              ),
                            _Segment(label: segments[i], scheme: scheme),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SelectableText(
                    path,
                    style: TextStyle(
                      color: scheme.onPrimary.withValues(alpha: 0.85),
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.label, required this.scheme});

  final String label;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.onPrimary.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: scheme.onPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
