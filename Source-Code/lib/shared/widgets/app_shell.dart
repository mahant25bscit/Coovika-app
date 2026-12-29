import 'package:material_ui/material_ui.dart';

import '../../features/explore/presentation/explore_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/saved/presentation/saved_screen.dart';

/// Top-level tabs of the Coovika application shell, in navigation order.
enum AppTab { home, explore, saved, profile }

/// Main application shell with the bottom [NavigationBar].
///
/// Features:
/// * selected/unselected destination states driven by [NavigationBar] and the
///   theme's indicator, icon and label styles;
/// * a fade + slide transition between tabs while every tab stays alive;
/// * system back navigation returns to the Home tab from any other tab.
class AppShell extends StatefulWidget {
  const AppShell({super.key, this.initialTab = AppTab.home});

  /// Tab shown when the shell first mounts.
  final AppTab initialTab;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const Duration _transitionDuration = Duration(milliseconds: 260);

  static const List<_ShellDestination> _destinations = <_ShellDestination>[
    _ShellDestination(
      tab: AppTab.home,
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
      screen: HomeScreen(),
    ),
    _ShellDestination(
      tab: AppTab.explore,
      label: 'Explore',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
      screen: ExploreScreen(),
    ),
    _ShellDestination(
      tab: AppTab.saved,
      label: 'Saved',
      icon: Icons.bookmark_border_rounded,
      selectedIcon: Icons.bookmark_rounded,
      screen: SavedScreen(),
    ),
    _ShellDestination(
      tab: AppTab.profile,
      label: 'Profile',
      icon: Icons.person_outline_rounded,
      selectedIcon: Icons.person_rounded,
      screen: ProfileScreen(),
    ),
  ];

  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialTab.index;
  }

  void _selectTab(int index) {
    if (index == _selectedIndex) {
      return;
    }
    setState(() => _selectedIndex = index);
  }

  /// System back: leave the current tab for Home before letting the app exit.
  void _handleBack(bool didPop, Object? result) {
    if (didPop || _selectedIndex == AppTab.home.index) {
      return;
    }
    _selectTab(AppTab.home.index);
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final Duration duration = reduceMotion
        ? Duration.zero
        : _transitionDuration;

    return PopScope<Object?>(
      canPop: _selectedIndex == AppTab.home.index,
      onPopInvokedWithResult: _handleBack,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            for (int index = 0; index < _destinations.length; index++)
              _AnimatedTab(
                key: ValueKey<AppTab>(_destinations[index].tab),
                isSelected: index == _selectedIndex,
                isBeforeSelected: index < _selectedIndex,
                duration: duration,
                child: _destinations[index].screen,
              ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectTab,
          destinations: <Widget>[
            for (final _ShellDestination destination in _destinations)
              NavigationDestination(
                icon: Icon(destination.icon),
                selectedIcon: Icon(destination.selectedIcon),
                label: destination.label,
              ),
          ],
        ),
      ),
    );
  }
}

/// Keeps a tab alive while animating its opacity and horizontal offset.
class _AnimatedTab extends StatelessWidget {
  const _AnimatedTab({
    super.key,
    required this.isSelected,
    required this.isBeforeSelected,
    required this.duration,
    required this.child,
  });

  final bool isSelected;
  final bool isBeforeSelected;
  final Duration duration;
  final Widget child;

  static const Curve _curve = Curves.easeOutCubic;
  static const Offset _hiddenOffset = Offset(0.045, 0);

  @override
  Widget build(BuildContext context) {
    final Offset offset = isSelected
        ? Offset.zero
        : (isBeforeSelected ? -_hiddenOffset : _hiddenOffset);

    return IgnorePointer(
      ignoring: !isSelected,
      child: ExcludeSemantics(
        excluding: !isSelected,
        child: AnimatedSlide(
          offset: offset,
          duration: duration,
          curve: _curve,
          child: AnimatedOpacity(
            opacity: isSelected ? 1 : 0,
            duration: duration,
            curve: _curve,
            child: TickerMode(enabled: isSelected, child: child),
          ),
        ),
      ),
    );
  }
}

class _ShellDestination {
  const _ShellDestination({
    required this.tab,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.screen,
  });

  final AppTab tab;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget screen;
}
