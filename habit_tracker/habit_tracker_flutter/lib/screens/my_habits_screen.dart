// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import '../utils/date_utils_helper.dart';
import '../widgets/habit_card.dart';
import '../widgets/state_views.dart';
import 'create_habit_screen.dart';
import 'edit_habit_screen.dart';
import 'habit_details_screen.dart';

/// 5. My Habits Screen: Browse, search, filter, activate/pause, edit, and delete habits.
class MyHabitsScreen extends StatefulWidget {
  final HabitAppController controller;

  const MyHabitsScreen({super.key, required this.controller});

  @override
  State<MyHabitsScreen> createState() => _MyHabitsScreenState();
}

class _MyHabitsScreenState extends State<MyHabitsScreen> {
  String _selectedCategory = 'All';
  String _statusFilter = 'all'; // all, active, paused
  String _searchQuery = '';

  Future<void> _deleteHabit(Habit habit) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete "${habit.name}"?',
      message:
          'This will permanently remove the habit and all of its completion history.',
      confirmLabel: 'Delete',
      isDestructive: true,
    );
    if (!ok || !mounted) return;
    try {
      await widget.controller.deleteHabit(habit.id!);
      if (mounted) showAppSnackBar(context, 'Habit deleted.');
    } catch (e) {
      if (mounted) {
        showAppSnackBar(
          context,
          DateUtilsHelper.errorMessage(e),
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final filtered = widget.controller.habits.where((item) {
          final h = item.habit;
          if (_selectedCategory != 'All' && h.category != _selectedCategory) {
            return false;
          }
          if (_statusFilter == 'active' && !h.isActive) return false;
          if (_statusFilter == 'paused' && h.isActive) return false;
          if (_searchQuery.isNotEmpty) {
            final q = _searchQuery.toLowerCase();
            final inName = h.name.toLowerCase().contains(q);
            final inDesc = (h.description ?? '').toLowerCase().contains(q);
            if (!inName && !inDesc) return false;
          }
          return true;
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('My Habits'),
            actions: [
              PopupMenuButton<String>(
                initialValue: _statusFilter,
                icon: const Icon(Icons.filter_list_rounded),
                tooltip: 'Filter status',
                onSelected: (v) => setState(() => _statusFilter = v),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'all', child: Text('All Habits')),
                  PopupMenuItem(value: 'active', child: Text('Active Only')),
                  PopupMenuItem(value: 'paused', child: Text('Paused Only')),
                ],
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppTheme.primaryGreen,
            foregroundColor: Colors.white,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      CreateHabitScreen(controller: widget.controller),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('Create Habit'),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search habits by name or description...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v.trim()),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: ['All', ...AppTheme.categories].map((cat) {
                    final selected = _selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
                        selectedColor:
                            AppTheme.primaryGreen.withValues(alpha: 0.14),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: widget.controller.isLoading &&
                        widget.controller.habits.isEmpty
                    ? const LoadingStateView()
                    : filtered.isEmpty
                        ? EmptyStateView(
                            icon: Icons.checklist_rounded,
                            title: widget.controller.habits.isEmpty
                                ? 'No habits yet'
                                : 'No matching habits',
                            subtitle: widget.controller.habits.isEmpty
                                ? 'Tap Create Habit to define your first daily or weekly routine.'
                                : 'Try clearing your search or category filter.',
                            actionLabel: widget.controller.habits.isEmpty
                                ? 'Create Habit'
                                : null,
                            onAction: widget.controller.habits.isEmpty
                                ? () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => CreateHabitScreen(
                                          controller: widget.controller,
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                          )
                        : RefreshIndicator(
                            onRefresh: widget.controller.refreshAll,
                            child: ListView.builder(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 4, 16, 96),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final item = filtered[index];
                                final habit = item.habit;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Column(
                                    children: [
                                      HabitCard(
                                        item: item,
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  HabitDetailsScreen(
                                                controller: widget.controller,
                                                habitId: habit.id!,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 4,
                                          right: 4,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            TextButton.icon(
                                              onPressed: () async {
                                                try {
                                                  await widget.controller
                                                      .toggleHabitActive(
                                                    habit.id!,
                                                    !habit.isActive,
                                                  );
                                                } catch (e) {
                                                  if (context.mounted) {
                                                    showAppSnackBar(
                                                      context,
                                                      DateUtilsHelper
                                                          .errorMessage(e),
                                                      isError: true,
                                                    );
                                                  }
                                                }
                                              },
                                              icon: Icon(
                                                habit.isActive
                                                    ? Icons
                                                        .pause_circle_outline_rounded
                                                    : Icons
                                                        .play_circle_outline_rounded,
                                                size: 16,
                                              ),
                                              label: Text(
                                                habit.isActive
                                                    ? 'Pause'
                                                    : 'Activate',
                                              ),
                                            ),
                                            TextButton.icon(
                                              onPressed: () {
                                                Navigator.of(context).push(
                                                  MaterialPageRoute<void>(
                                                    builder: (_) =>
                                                        EditHabitScreen(
                                                      controller:
                                                          widget.controller,
                                                      item: item,
                                                    ),
                                                  ),
                                                );
                                              },
                                              icon: const Icon(
                                                Icons.edit_outlined,
                                                size: 16,
                                              ),
                                              label: const Text('Edit'),
                                            ),
                                            TextButton.icon(
                                              style: TextButton.styleFrom(
                                                foregroundColor:
                                                    AppTheme.errorRed,
                                              ),
                                              onPressed: () =>
                                                  _deleteHabit(habit),
                                              icon: const Icon(
                                                Icons.delete_outline_rounded,
                                                size: 16,
                                              ),
                                              label: const Text('Delete'),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
