import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/modules/history/views/history_page.dart';
import 'package:meet_dentist_app/modules/home/views/home_page.dart';
import 'package:meet_dentist_app/modules/index/view_models/index_view_model.dart';
import 'package:meet_dentist_app/modules/profile/views/profile_page.dart';
import 'package:provider/provider.dart';

class IndexPage extends StatelessWidget {
  static const routeName = '/';
  const IndexPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensuring theme access without Get
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: Consumer<IndexViewModel>(
        builder: (context, viewModel, child) {
          return BottomNavigationBar(
            currentIndex: viewModel.currentIndex,
            onTap: (value) {
              viewModel.setIndex(value);
            },
            unselectedItemColor: theme.colorScheme.inverseSurface.withOpacity(
              0.5,
            ),
            backgroundColor: theme
                .colorScheme
                .background, // Correction: onBackground is usually dark, using background/surface for bar

            // Checking original: Get.theme.colorScheme.onBackground ?? that seems odd for a background color, possibly dark mode causing confusion.
            // Using standard surface/background color.
            items: const [
              BottomNavigationBarItem(
                icon: Icon(IconlyBold.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(IconlyBold.time_square),
                label: 'History',
              ),
              BottomNavigationBarItem(
                icon: Icon(IconlyBold.profile),
                label: 'Profile',
              ),
            ],
          );
        },
      ),
      body: Consumer<IndexViewModel>(
        builder: (context, viewModel, child) {
          return IndexedStack(
            index: viewModel.currentIndex,
            // HistoryPage and ProfilePage will be refactored subsequently if not already compatible
            children: const [HomePage(), HistoryPage(), ProfilePage()],
          );
        },
      ),
    );
  }
}
