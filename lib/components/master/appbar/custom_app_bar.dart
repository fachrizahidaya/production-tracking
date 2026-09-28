import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/button/action_button.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onReturn;
  final List<Widget>? actions;
<<<<<<< HEAD
<<<<<<< HEAD
  final bool isWithNotification;
  final int notificationCount;
  final VoidCallback? onNotifications;
  final String notificationTooltip;
  final bool isWithAnomalyNotification;
  final int anomalyNotificationCount;
  final VoidCallback? onAnomalyNotifications;
  final String anomalyNotificationTooltip;
=======
>>>>>>> d8439a42 (fix: refactor code)
  final bool isWithAccount;
  final bool showAvatar;
=======
  final bool isWithNotification;
  final int reworkNotificationCount;
  final VoidCallback? onReworkNotifications;
  final bool isWithAccount;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
=======
>>>>>>> 2b8d7653 (fix: user name di appbar)
=======
  final bool showAvatar;
>>>>>>> a9d26d44 (fix: responsive UI to mobile)
  final bool showNameWithAvatar;
  final tab;
  final bool? canDelete;
  final bool? canUpdate;
  final handleDelete;
  final handleUpdate;
  final handleFinish;
  final handleLogout;
  final id;
  final label;
  final user;
  final deleteStatus;
  final updateStatus;
  final isTextEditor;
  final handleSave;
  final name;
  final bool isLoading;
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 0a64a43f (fix: dashboard)
  final bool isDashboardSettingsLoading;
  final VoidCallback? onDashboardSettings;
  final VoidCallback? onReportSettings;
<<<<<<< HEAD
<<<<<<< HEAD
  final VoidCallback? onEdit;
=======
  final VoidCallback? onDashboardSettings;
>>>>>>> da735e0d (feat: widget controller)
=======
>>>>>>> 951ed051 (feat:)
=======
  final VoidCallback? onEdit;
>>>>>>> 2c7d9bab (fix: rework)

  const CustomAppBar(
      {super.key,
      required this.title,
      this.onReturn,
      this.actions,
<<<<<<< HEAD
<<<<<<< HEAD
      this.isWithNotification = false,
<<<<<<< HEAD
      this.notificationCount = 0,
      this.onNotifications,
      this.notificationTooltip = 'Evaluasi',
      this.isWithAnomalyNotification = false,
      this.anomalyNotificationCount = 0,
      this.onAnomalyNotifications,
      this.anomalyNotificationTooltip = 'Notifikasi',
=======
>>>>>>> d8439a42 (fix: refactor code)
=======
      this.isWithNotification = false,
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
=======
      this.reworkNotificationCount = 0,
      this.onReworkNotifications,
>>>>>>> a9d26d44 (fix: responsive UI to mobile)
      this.isWithAccount = false,
      this.showAvatar = true,
      this.tab,
      this.canDelete,
      this.canUpdate,
      this.handleDelete,
      this.handleUpdate,
      this.id,
      this.label,
      this.handleLogout,
      this.user,
      this.deleteStatus,
      this.updateStatus,
      this.isTextEditor = false,
      this.handleSave,
      this.name,
<<<<<<< HEAD
<<<<<<< HEAD
      this.handleFinish,
      this.isLoading = false,
<<<<<<< HEAD
      this.isDashboardSettingsLoading = false,
      this.onDashboardSettings,
      this.onReportSettings,
      this.onEdit,
      this.showNameWithAvatar = false});
=======
      this.isLoading = false});
>>>>>>> d8439a42 (fix: refactor code)
=======
      this.handleFinish,
      this.isLoading = false,
      this.isDashboardSettingsLoading = false,
      this.onDashboardSettings,
      this.onReportSettings,
      this.onEdit,
      this.showNameWithAvatar = false});
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
=======
      this.showNameWithAvatar = false});
>>>>>>> 2b8d7653 (fix: user name di appbar)

  @override
  Widget build(BuildContext context) {
    String getInitial(String? name) {
      if (name == null || name.trim().isEmpty) return '?';
      return name.trim()[0].toUpperCase();
    }

    return AppBar(
      leading: onReturn != null
          ? IconButton(
              onPressed: onReturn,
              icon: Icon(Icons.chevron_left),
            )
          : null,
      title: Text(
        title,
        style: TextStyle(
          fontSize: CustomTheme().fontSize('xl'),
        ),
      ),
      actions: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        if (isWithNotification)
          _buildNotificationButton(
            tooltip: notificationTooltip,
            icon: Icons.assignment_late_outlined,
            count: notificationCount,
            onPressed: onNotifications,
          ),
        if (isWithAnomalyNotification)
          _buildNotificationButton(
            tooltip: anomalyNotificationTooltip,
            icon: Icons.notifications_outlined,
            count: anomalyNotificationCount,
            onPressed: onAnomalyNotifications,
          ),
=======
>>>>>>> 0a64a43f (fix: dashboard)
=======
        if (isWithNotification)
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: 'Evaluasi Rework',
                onPressed: onReworkNotifications,
                icon: const Icon(Icons.assignment_late_outlined),
              ),
              if (reworkNotificationCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(
                      reworkNotificationCount > 99
                          ? '99+'
                          : reworkNotificationCount.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
>>>>>>> a9d26d44 (fix: responsive UI to mobile)
        if (isDashboardSettingsLoading)
          const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        else if (onDashboardSettings != null)
<<<<<<< HEAD
=======
        if (onDashboardSettings != null)
>>>>>>> da735e0d (feat: widget controller)
=======
>>>>>>> 0a64a43f (fix: dashboard)
          IconButton(
            tooltip: 'Atur widget dashboard',
            onPressed: onDashboardSettings,
            icon: const Icon(Icons.dashboard_customize_outlined),
          ),
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 951ed051 (feat:)
        if (onReportSettings != null)
          IconButton(
            tooltip: 'Atur widget laporan',
            onPressed: onReportSettings,
            icon: const Icon(Icons.dashboard_customize_outlined),
          ),
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 2c7d9bab (fix: rework)
        if (onEdit != null)
          IconButton(
            tooltip: 'Edit',
            onPressed: onEdit,
            icon: const Icon(Icons.edit_outlined),
          ),
<<<<<<< HEAD
=======
>>>>>>> da735e0d (feat: widget controller)
=======
>>>>>>> 951ed051 (feat:)
=======
>>>>>>> 2c7d9bab (fix: rework)
        if (isWithAccount)
          PopupMenuButton<String>(
            icon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showNameWithAvatar)
                    Text(
                      name ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: CustomTheme().fontSize('md'),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> a9d26d44 (fix: responsive UI to mobile)
                  if (showAvatar)
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: CustomTheme().colors('primary'),
                      child: Text(
                        getInitial(name),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: CustomTheme().fontSize('sm'),
                        ),
<<<<<<< HEAD
                      ),
                    )
                  else
                    const Icon(Icons.account_circle_outlined),
=======
=======
>>>>>>> 2b8d7653 (fix: user name di appbar)
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: CustomTheme().colors('primary'),
                    child: Text(
                      getInitial(name),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: CustomTheme().fontSize('sm'),
                      ),
                    ),
                  ),
<<<<<<< HEAD
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
=======
>>>>>>> 2b8d7653 (fix: user name di appbar)
=======
                      ),
                    )
                  else
                    const Icon(Icons.account_circle_outlined),
>>>>>>> a9d26d44 (fix: responsive UI to mobile)
                ].separatedBy(CustomTheme().hGap('xl'))),
            color: Colors.white,
            offset: Offset(0, 40),
            onSelected: (value) {
              if (value == 'logout') {
                handleLogout();
              }

              if (value == 'account') {
                Navigator.pushNamed(context, '/account');
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'user',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name),
                    Text(
                      '@$user',
                      style: TextStyle(
                        fontSize: CustomTheme().fontSize('sm'),
                        color: CustomTheme().colors('secondary'),
                      ),
                    ),
                  ].separatedBy(
                    CustomTheme().vGap('sm'),
                  ),
                ),
              ),
              PopupMenuItem(
                value: 'account',
                child: Text('Account'),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Text('Log Out'),
              ),
            ],
          ),

        /// TAMPILKAN SETELAH LOADING SELESAI
        if (!isLoading)
          Row(
            children: [
              if (updateStatus == true)
                ActionTextButton(
                  label: 'Edit',
                  onPressed: handleUpdate,
                ),
              if (deleteStatus == true)
                ActionTextButton(
                  label: 'Hapus',
                  textColor: Colors.red,
                  borderColor: Colors.red,
                  onPressed: () => handleDelete(id.toString()),
                ),
            ],
          ),

        /// ACTION CUSTOM JUGA MENUNGGU LOADING
        if (!isLoading) ...?actions,
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(48),
        child: Column(
          children: [
            if (tab != null) tab!,
            Container(
              color: Colors.grey.shade300,
              height: 1.0,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationButton({
    required String tooltip,
    required IconData icon,
    required int count,
    VoidCallback? onPressed,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          icon: Icon(icon),
        ),
        if (count > 0)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              constraints: const BoxConstraints(
                minWidth: 18,
                minHeight: 18,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Text(
                count > 99 ? '99+' : count.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
