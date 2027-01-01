// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../services/reminder_notification_service.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/state_views.dart';

/// 14. Profile and Settings Screen: User profile editing, reminder settings, permissions, and logout.
class ProfileSettingsScreen extends StatefulWidget {
  final HabitAppController controller;

  const ProfileSettingsScreen({super.key, required this.controller});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _timezoneController = TextEditingController();
  int _dailyGoal = 5;
  bool _notificationsEnabled = true;
  String _defaultReminderTime = '08:00';
  bool _hydrated = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _timezoneController.dispose();
    super.dispose();
  }

  void _syncFromProfile(UserProfile profile) {
    if (_hydrated) return;
    _nameController.text = profile.fullName;
    _bioController.text = profile.bio ?? '';
    _timezoneController.text = profile.timezone;
    _dailyGoal = profile.dailyGoalTarget;
    _notificationsEnabled = profile.notificationsEnabled;
    _defaultReminderTime = profile.defaultReminderTime;
    _hydrated = true;
  }

  Future<void> _pickDefaultTime() async {
    final parts = _defaultReminderTime.split(':');
    final initial = TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 8,
      minute: int.tryParse(parts[1]) ?? 0,
    );
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked != null) {
      setState(() {
        _defaultReminderTime =
            '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_nameController.text.trim().isEmpty) {
      showAppSnackBar(context, 'Full name is required.', isError: true);
      return;
    }
    setState(() => _isSaving = true);
    try {
      await widget.controller.updateProfile(
        fullName: _nameController.text.trim(),
        bio: _bioController.text.trim(),
        dailyGoalTarget: _dailyGoal,
        timezone: _timezoneController.text.trim(),
        notificationsEnabled: _notificationsEnabled,
        defaultReminderTime: _defaultReminderTime,
      );
      if (mounted) showAppSnackBar(context, 'Profile & settings saved.');
    } catch (e) {
      if (mounted) {
        showAppSnackBar(
          context,
          DateUtilsHelper.errorMessage(e),
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _signOut() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Sign Out?',
      message: 'You can sign back in anytime with your email and password.',
      confirmLabel: 'Sign Out',
    );
    if (!ok || !mounted) return;
    await widget.controller.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final profile = widget.controller.profile;
        if (profile != null) {
          _syncFromProfile(profile);
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Profile & Settings')),
          body: profile == null
              ? const LoadingStateView(message: 'Loading profile...')
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: AppTheme.primaryGreen,
                              child: Text(
                                profile.fullName.isNotEmpty
                                    ? profile.fullName[0].toUpperCase()
                                    : 'H',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.fullName,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    profile.email,
                                    style: const TextStyle(
                                      color: AppTheme.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Profile Details',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _bioController,
                              maxLines: 2,
                              decoration: const InputDecoration(
                                labelText: 'Motivational Bio (optional)',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _timezoneController,
                              decoration: const InputDecoration(
                                labelText: 'Timezone',
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Daily Habit Goal',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: _dailyGoal > 1
                                          ? () => setState(() => _dailyGoal--)
                                          : null,
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                      ),
                                    ),
                                    Text(
                                      '$_dailyGoal',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: _dailyGoal < 30
                                          ? () => setState(() => _dailyGoal++)
                                          : null,
                                      icon:
                                          const Icon(Icons.add_circle_outline),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Reminder & Notification Settings',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Enable Habit Reminders'),
                              subtitle: const Text(
                                'Schedules local notifications & in-app alerts',
                              ),
                              value: _notificationsEnabled,
                              onChanged: (v) =>
                                  setState(() => _notificationsEnabled = v),
                            ),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.schedule_rounded),
                              title: const Text('Default Reminder Time'),
                              subtitle: Text(_defaultReminderTime),
                              trailing: TextButton(
                                onPressed: _pickDefaultTime,
                                child: const Text('Change'),
                              ),
                            ),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading:
                                  const Icon(Icons.notifications_none_rounded),
                              title: const Text('Device Notification Permission'),
                              subtitle: const Text(
                                'Grant OS permission for background alerts',
                              ),
                              trailing: OutlinedButton(
                                onPressed: () async {
                                  final granted =
                                      await ReminderNotificationService.instance
                                          .requestPermissions();
                                  if (context.mounted) {
                                    showAppSnackBar(
                                      context,
                                      granted
                                          ? 'Notification permission ready.'
                                          : 'Permission denied in system settings.',
                                    );
                                  }
                                },
                                child: const Text('Enable'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Per-Habit Reminders (${widget.controller.reminders.length})',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (widget.controller.habits.isEmpty)
                              const Text(
                                'Create habits to configure individual reminder times.',
                                style: TextStyle(color: AppTheme.textSecondary),
                              )
                            else
                              ...widget.controller.habits.map((item) {
                                final rem = item.reminder;
                                return SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(item.habit.name),
                                  subtitle: Text(
                                    rem == null
                                        ? 'No reminder set (default $_defaultReminderTime)'
                                        : 'Scheduled at ${rem.reminderTime}',
                                  ),
                                  value: rem?.isEnabled ?? false,
                                  onChanged: (enabled) async {
                                    try {
                                      await widget.controller.upsertReminder(
                                        habitId: item.habit.id!,
                                        reminderTime:
                                            rem?.reminderTime ?? _defaultReminderTime,
                                        isEnabled: enabled,
                                        daysOfWeek: item.habit.selectedWeekdays,
                                        message: rem?.message,
                                      );
                                    } catch (e) {
                                      if (context.mounted) {
                                        showAppSnackBar(
                                          context,
                                          DateUtilsHelper.errorMessage(e),
                                          isError: true,
                                        );
                                      }
                                    }
                                  },
                                );
                              }),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: _isSaving ? null : _saveProfile,
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Save Profile & Settings'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.errorRed,
                        side: BorderSide(
                          color: AppTheme.errorRed.withValues(alpha: 0.4),
                        ),
                      ),
                      onPressed: _signOut,
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Sign Out'),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
