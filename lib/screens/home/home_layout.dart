import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/drawer/app_drawer.dart';
import 'package:textile_tracking/helpers/layout/app_layout.dart';
import 'package:textile_tracking/screens/dashboard/index.dart';

class HomeLayout extends StatefulWidget {
  final user;
  final name;
  final isMobile;
  final hasEvaluationAccess;
  final evaluationNotificationCount;
  final singleEvaluationTooltip;
  final onEvaluationNotificationsTap;
  final canViewNotifications;
  final anomalyNotificationCount;
  final showNotificationChooser;
  final handleLogout;
  final handleFetchMenu;
  final refreshEvaluationNotifications;

  const HomeLayout(
      {super.key,
      this.isMobile,
      this.anomalyNotificationCount,
      this.user,
      this.name,
      this.canViewNotifications,
      this.evaluationNotificationCount,
      this.handleFetchMenu,
      this.handleLogout,
      this.hasEvaluationAccess,
      this.onEvaluationNotificationsTap,
      this.refreshEvaluationNotifications,
      this.showNotificationChooser,
      this.singleEvaluationTooltip});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  @override
  Widget build(BuildContext context) {
    return AppLayout(
      isMobile: widget.isMobile,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (!didPop) {
            SystemNavigator.pop();
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            title: 'TexTrack',
            isWithNotification: widget.hasEvaluationAccess,
            notificationCount: widget.evaluationNotificationCount,
            notificationTooltip: widget.singleEvaluationTooltip,
            onNotifications: widget.onEvaluationNotificationsTap,
            isWithAnomalyNotification: widget.canViewNotifications,
            anomalyNotificationCount: widget.anomalyNotificationCount,
            onAnomalyNotifications: widget.showNotificationChooser,
            handleLogout: () => widget.handleLogout(context),
            isWithAccount: true,
            user: widget.user,
            name: widget.name,
            showAvatar: !widget.isMobile,
            showNameWithAvatar: !widget.isMobile,
          ),
          drawer: AppDrawer(
            handleLogout: () => widget.handleLogout(context),
            handleFetchMenu: () => widget.handleFetchMenu(),
          ),
          body: SafeArea(
            child: Dashboard(
              isMobile: widget.isMobile,
              onRefreshReworkNotifications:
                  widget.refreshEvaluationNotifications,
            ),
          ),
        ),
      ),
    );
  }
}
