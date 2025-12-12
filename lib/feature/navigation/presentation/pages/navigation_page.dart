import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/blocs/permission/permission_bloc.dart';
import '../../../calendar/presentation/pages/calendar_page.dart';
import '../../../home/presentation/pages/home/home_page.dart';
import '../../../notification/presentation/pages/noti_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../widgets/bottom_nav.dart';

class NavigationPage extends StatefulWidget {
  final int initialPage;
  const NavigationPage({super.key, this.initialPage = 0});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  late final PageController _pageController;
  late final SelectBloc<int> _selectBloc;

  final List<Widget> listPages = [
    HomePage(),
    CalendarPage(),
    NotificationPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialPage);
    _selectBloc = sl<SelectBloc<int>>()..add(SelectEvent.select(value: widget.initialPage));
  }

  @override
  void dispose() {
    _selectBloc.close();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<PermissionBloc>()..add(CheckPermissions()),
      child: BlocConsumer<PermissionBloc, PermissionState>(
        listener: (context, state) {
          state.maybeWhen(
            denied: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Cần quyền truy cập',
                    content:
                    'Ứng dụng cần quyền truy cập camera và thư viện ảnh để hoạt động. Vui lòng cấp quyền.',
                    type: DialogType.okCancel,
                    confirmText: 'Cấp quyền',
                    cancelText: 'Hủy',
                    onConfirm: () {
                      context.read<PermissionBloc>().add(RequestPermissions());
                    },
                  );
                }
              });
            },
            permanentlyDenied: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Quyền bị từ chối vĩnh viễn',
                    content:
                    'Quyền truy cập đã bị từ chối vĩnh viễn. Vui lòng vào Settings để cấp quyền camera và thư viện ảnh.',
                    type: DialogType.okCancel,
                    confirmText: 'Mở Settings',
                    cancelText: 'Hủy',
                    onConfirm: () {
                      context.read<PermissionBloc>().add(OpenAppSettings());
                    },
                  );
                }
              });
            },
            failure: (failure) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) {
                  showAppDialog(
                    context,
                    title: 'Lỗi quyền truy cập',
                    content: failure.err,
                    type: DialogType.ok,
                  );
                }
              });
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => Scaffold(body: Center(child: CircularProgressIndicator())),
            granted: () => _buildMainScaffold(),
            denied: () => _buildMainScaffold(), // vẫn build page nhưng dialog bật
            permanentlyDenied: () => _buildMainScaffold(),
            failure: (_) => _buildMainScaffold(),
          );
        },
      ),
    );
  }

  Widget _buildMainScaffold() {
    return BlocProvider.value(
      value: _selectBloc,
      child: BlocBuilder<SelectBloc<int>, SelectState<int>>(
        builder: (context, state) {
          return Scaffold(
            body: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                _selectBloc.add(SelectEvent.select(value: index));
              },
              itemCount: listPages.length,
              itemBuilder: (_, index) => listPages[index],
              physics: const NeverScrollableScrollPhysics(),
            ),
            bottomNavigationBar: BottomNav(pageController: _pageController),
          );
        },
      ),
    );
  }
}
