// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../client.dart';
import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/state_views.dart';

/// Shared form body used by Create Habit and Edit Habit screens.
class HabitFormView extends StatefulWidget {
  final HabitAppController controller;
  final HabitWithProgress? existingItem;
  final VoidCallback? onDeleted;

  const HabitFormView({
    super.key,
    required this.controller,
    this.existingItem,
    this.onDeleted,
  });

  @override
  State<HabitFormView> createState() => _HabitFormViewState();
}

class _HabitFormViewState extends State<HabitFormView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _unitController;
  late final TextEditingController _reminderMessageController;

  late String _category;
  late String _frequencyType;
  late Set<int> _selectedWeekdays;
  late int _weeklyTargetCount;
  late int _targetCount;
  late DateTime _startDate;
  late String _colorHex;
  late String _iconName;
  late bool _isActive;
  late bool _enableReminder;
  late TimeOfDay _reminderTime;
  bool _isSaving = false;

  bool get _isEditing => widget.existingItem != null;

  @override
  void initState() {
    super.initState();
    final habit = widget.existingItem?.habit;
    final reminder = widget.existingItem?.reminder;

    _nameController = TextEditingController(text: habit?.name ?? '');
    _descriptionController =
        TextEditingController(text: habit?.description ?? '');
    _unitController = TextEditingController(text: habit?.unitLabel ?? '');
    _reminderMessageController =
        TextEditingController(text: reminder?.message ?? '');

    _category = habit?.category ?? AppTheme.categories.first;
    _frequencyType = habit?.frequencyType ?? 'daily';
    _selectedWeekdays = {
      ...(habit?.selectedWeekdays ?? [1, 3, 5]),
    };
    _weeklyTargetCount = habit?.weeklyTargetCount ?? 3;
    _targetCount = habit?.targetCount ?? 1;
    _startDate = habit != null
        ? DateUtilsHelper.parseDate(habit.startDate)
        : DateTime.now();
    _colorHex = habit?.colorHex ?? AppTheme.habitColorHexes.first;
    _iconName = habit?.iconName ?? 'check_circle';
    _isActive = habit?.isActive ?? true;
    _enableReminder = reminder?.isEnabled ?? false;

    final remParts = (reminder?.reminderTime ?? '08:00').split(':');
    _reminderTime = TimeOfDay(
      hour: int.tryParse(remParts[0]) ?? 8,
      minute: int.tryParse(remParts[1]) ?? 0,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _unitController.dispose();
    _reminderMessageController.dispose();
    super.dispose();
  }

  String _formatTimeOfDay(TimeOfDay t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _startDate = picked);
    }
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (picked != null) {
      setState(() => _reminderTime = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_frequencyType == 'weekdays' && _selectedWeekdays.isEmpty) {
      showAppSnackBar(
        context,
        'Please select at least one weekday.',
        isError: true,
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final startDateStr = DateUtilsHelper.formatDate(_startDate);
      final weekdaysList = _selectedWeekdays.toList()..sort();
      final remTimeStr = _formatTimeOfDay(_reminderTime);

      if (_isEditing) {
        final habitId = widget.existingItem!.habit.id!;
        await client.habit.updateHabit(
          habitId: habitId,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category,
          frequencyType: _frequencyType,
          selectedWeekdays:
              _frequencyType == 'weekdays' ? weekdaysList : null,
          weeklyTargetCount:
              _frequencyType == 'custom_weekly' ? _weeklyTargetCount : 1,
          targetCount: _targetCount,
          unitLabel: _unitController.text.trim(),
          startDate: startDateStr,
          colorHex: _colorHex,
          iconName: _iconName,
          isActive: _isActive,
        );
        if (_enableReminder || widget.existingItem?.reminder != null) {
          await client.reminder.upsertReminder(
            habitId: habitId,
            reminderTime: remTimeStr,
            isEnabled: _enableReminder,
            daysOfWeek: _frequencyType == 'weekdays' ? weekdaysList : null,
            message: _reminderMessageController.text.trim(),
          );
        }
      } else {
        await client.habit.createHabit(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          category: _category,
          frequencyType: _frequencyType,
          selectedWeekdays:
              _frequencyType == 'weekdays' ? weekdaysList : null,
          weeklyTargetCount:
              _frequencyType == 'custom_weekly' ? _weeklyTargetCount : 1,
          targetCount: _targetCount,
          unitLabel: _unitController.text.trim(),
          startDate: startDateStr,
          colorHex: _colorHex,
          iconName: _iconName,
          enableReminder: _enableReminder,
          reminderTime: _enableReminder ? remTimeStr : null,
          reminderMessage: _reminderMessageController.text.trim(),
        );
      }

      await widget.controller.refreshAll();
      if (mounted) {
        showAppSnackBar(
          context,
          _isEditing ? 'Habit updated!' : 'Habit created!',
        );
        Navigator.of(context).pop(true);
      }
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

  Future<void> _deleteHabit() async {
    final habit = widget.existingItem?.habit;
    if (habit?.id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: 'Delete "${habit!.name}"?',
      message: 'All completion records and reminders will be deleted.',
      confirmLabel: 'Delete',
      isDestructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _isSaving = true);
    try {
      await widget.controller.deleteHabit(habit.id!);
      if (mounted) {
        showAppSnackBar(context, 'Habit deleted.');
        Navigator.of(context).pop(true);
        widget.onDeleted?.call();
      }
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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Basic Information',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Habit Name *',
                      hintText: 'e.g., Drink 8 glasses of water',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Habit name is required'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      hintText: 'Why does this habit matter to you?',
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: AppTheme.categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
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
                    'Schedule & Target',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _freqChip('daily', 'Daily'),
                      _freqChip('weekly', 'Weekly (1x)'),
                      _freqChip('weekdays', 'Selected Weekdays'),
                      _freqChip('custom_weekly', 'Custom Weekly'),
                    ],
                  ),
                  if (_frequencyType == 'weekdays') ...[
                    const SizedBox(height: 14),
                    const Text(
                      'Select Weekdays',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: List.generate(7, (idx) {
                        final weekday = idx + 1;
                        final selected = _selectedWeekdays.contains(weekday);
                        return FilterChip(
                          label: Text(DateUtilsHelper.shortWeekdays[idx]),
                          selected: selected,
                          onSelected: (val) {
                            setState(() {
                              if (val) {
                                _selectedWeekdays.add(weekday);
                              } else {
                                _selectedWeekdays.remove(weekday);
                              }
                            });
                          },
                        );
                      }),
                    ),
                  ],
                  if (_frequencyType == 'custom_weekly') ...[
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Weekly Target Days',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: _weeklyTargetCount > 1
                                  ? () => setState(() => _weeklyTargetCount--)
                                  : null,
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '$_weeklyTargetCount / week',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            IconButton(
                              onPressed: _weeklyTargetCount < 7
                                  ? () => setState(() => _weeklyTargetCount++)
                                  : null,
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Daily Target Count',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: _targetCount > 1
                                      ? () => setState(() => _targetCount--)
                                      : null,
                                  icon:
                                      const Icon(Icons.remove_circle_outline),
                                ),
                                Text(
                                  '$_targetCount',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _targetCount < 50
                                      ? () => setState(() => _targetCount++)
                                      : null,
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _unitController,
                          decoration: const InputDecoration(
                            labelText: 'Unit (optional)',
                            hintText: 'glasses, mins...',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_today_outlined),
                    title: const Text('Start Date'),
                    subtitle: Text(DateUtilsHelper.formatDate(_startDate)),
                    trailing: TextButton(
                      onPressed: _pickStartDate,
                      child: const Text('Change'),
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
                    'Color & Icon',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: AppTheme.habitColorHexes.map((hex) {
                      final color = AppTheme.parseHex(hex);
                      final selected = _colorHex.toUpperCase() == hex;
                      return GestureDetector(
                        onTap: () => setState(() => _colorHex = hex),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(
                                    color: AppTheme.textPrimary,
                                    width: 3,
                                  )
                                : null,
                          ),
                          child: selected
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                )
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: AppTheme.habitIcons.entries.map((entry) {
                      final selected = _iconName == entry.key;
                      final activeColor = AppTheme.parseHex(_colorHex);
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => setState(() => _iconName = entry.key),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: selected
                                ? activeColor.withValues(alpha: 0.14)
                                : AppTheme.surfaceBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? activeColor
                                  : AppTheme.borderSubtle,
                            ),
                          ),
                          child: Icon(
                            entry.value,
                            color:
                                selected ? activeColor : AppTheme.textSecondary,
                          ),
                        ),
                      );
                    }).toList(),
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
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Habit Reminder',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: const Text('Receive daily reminders for this habit'),
                    value: _enableReminder,
                    onChanged: (v) => setState(() => _enableReminder = v),
                  ),
                  if (_enableReminder) ...[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.alarm_rounded),
                      title: const Text('Reminder Time'),
                      subtitle: Text(_formatTimeOfDay(_reminderTime)),
                      trailing: TextButton(
                        onPressed: _pickReminderTime,
                        child: const Text('Set Time'),
                      ),
                    ),
                    TextFormField(
                      controller: _reminderMessageController,
                      decoration: const InputDecoration(
                        labelText: 'Custom Reminder Note (optional)',
                        hintText: 'Time to build your streak!',
                      ),
                    ),
                  ],
                  if (_isEditing) ...[
                    const Divider(height: 24),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Habit Active',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text(
                        'Inactive habits stay paused without losing history',
                      ),
                      value: _isActive,
                      onChanged: (v) => setState(() => _isActive = v),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          ElevatedButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: Colors.white,
                    ),
                  )
                : Text(_isEditing ? 'Save Changes' : 'Create Habit'),
          ),
          if (_isEditing) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.errorRed,
                side: BorderSide(color: AppTheme.errorRed.withValues(alpha: 0.4)),
              ),
              onPressed: _isSaving ? null : _deleteHabit,
              icon: const Icon(Icons.delete_outline_rounded),
              label: const Text('Delete Habit'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _freqChip(String value, String label) {
    return ChoiceChip(
      label: Text(label),
      selected: _frequencyType == value,
      onSelected: (_) => setState(() => _frequencyType = value),
      selectedColor: AppTheme.primaryGreen.withValues(alpha: 0.14),
    );
  }
}
