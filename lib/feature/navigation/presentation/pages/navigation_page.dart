import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../calendar/presentation/pages/calendar_page.dart';
import '../../../home/presentation/pages/class/home_page.dart';
import '../../../notification/presentation/pages/noti_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../widgets/bottom_nav.dart';

class NavigationPage extends StatefulWidget {
  final int initialPage;
  const NavigationPage({
    super.key,
    this.initialPage = 0,
  });

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  final listPages = [
    HomePage(),
    CalendarPage(),
    NotificationPage(),
    ProfilePage(),
  ];

  late final SelectBloc<int> _selectBloc;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialPage);

    _selectBloc = sl<SelectBloc<int>>()
      ..add(SelectEvent.select(value: widget.initialPage));
  }

  @override
  void dispose() {
    _selectBloc.close();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _selectBloc,
      child: BlocBuilder<SelectBloc<int>, SelectState<int>>(
        builder: (context, state) {
          return Scaffold(
            body: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                context.read<SelectBloc<int>>().add(SelectEvent.select(value: index));
              },
              itemCount: listPages.length,
              itemBuilder: (context, index) => listPages[index],
              physics: const NeverScrollableScrollPhysics(),
            ),
            bottomNavigationBar: BottomNav(
              pageController: _pageController,
            ),
          );
        },
      ),
    );
  }
}