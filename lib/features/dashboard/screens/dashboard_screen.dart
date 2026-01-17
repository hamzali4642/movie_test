import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../watch/screens/watch_screen.dart';
import '../../media_library/screens/media_library_screen.dart';
import '../../more/screens/more_screen.dart';
import '../bloc/dashboard_bloc.dart';
import '../../../core/widgets/bottom_nav_icon.dart';
import '../../../core/constants/app_colors.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc(),
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.selectedIndex,
            children: const [
              DashboardTabScreen(),
              WatchScreen(),
              MediaLibraryScreen(),
              MoreScreen(),
            ],
          ),
          bottomNavigationBar: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(27),
              topRight: Radius.circular(27),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(27),
                  topRight: Radius.circular(27),
                ),
              ),
              child: SafeArea(
                top: false,
                child: ClipRRect(
                  child: Container(
                    padding: const EdgeInsets.only(top: 20),
                    color: AppColors.primary,
                    child: BottomNavigationBar(
                      currentIndex: state.selectedIndex,
                      onTap: (index) {
                        context.read<DashboardBloc>().add(
                          DashboardTabChanged(index),
                        );
                      },
                      elevation: 0,
                      backgroundColor: Colors.transparent,
                      items: [
                        BottomNavigationBarItem(
                          icon: BottomNavIcon(
                            iconPath: 'assets/icons/dahboard.png',
                            isActive: state.selectedIndex == 0,
                          ),
                          activeIcon: BottomNavIcon(
                            iconPath: 'assets/icons/dahboard.png',
                            isActive: true,
                          ),
                          label: 'Dashboard',
                        ),
                        BottomNavigationBarItem(
                          icon: BottomNavIcon(
                            iconPath: 'assets/icons/watch.png',
                            isActive: state.selectedIndex == 1,
                          ),
                          activeIcon: BottomNavIcon(
                            iconPath: 'assets/icons/watch.png',
                            isActive: true,
                          ),
                          label: 'Watch',
                        ),
                        BottomNavigationBarItem(
                          icon: BottomNavIcon(
                            iconPath: 'assets/icons/mediaLibrary.png',
                            isActive: state.selectedIndex == 2,
                          ),
                          activeIcon: BottomNavIcon(
                            iconPath: 'assets/icons/mediaLibrary.png',
                            isActive: true,
                          ),
                          label: 'Media Library',
                        ),
                        BottomNavigationBarItem(
                          icon: BottomNavIcon(
                            iconPath: 'assets/icons/more.png',
                            isActive: state.selectedIndex == 3,
                          ),
                          activeIcon: BottomNavIcon(
                            iconPath: 'assets/icons/more.png',
                            isActive: true,
                          ),
                          label: 'More',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class DashboardTabScreen extends StatelessWidget {
  const DashboardTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: const Center(child: Text('Dashboard Screen')),
    );
  }
}
