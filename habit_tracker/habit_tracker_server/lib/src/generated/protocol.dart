/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:habit_tracker_server/src/generated/habit_reminder.dart'
    as _icpg7ugy;
import 'package:habit_tracker_server/src/generated/habit_with_progress.dart'
    as _ip46esqj;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'activity_item.dart' as _irh51hj1;
import 'app_exception.dart' as _it4z223c;
import 'calendar_day_summary.dart' as _i3cgjfud;
import 'category_stat.dart' as _iqcq50w2;
import 'daily_progress_summary.dart' as _imnwlfvc;
import 'dashboard_summary.dart' as _ijes90i9;
import 'habit.dart' as _ico243dm;
import 'habit_completion.dart' as _iaiimrw9;
import 'habit_period_summary.dart' as _img2wpr8;
import 'habit_reminder.dart' as _iilnbqx4;
import 'habit_statistics.dart' as _i6mwneqt;
import 'habit_with_progress.dart' as _ihlk801k;
import 'monthly_progress_summary.dart' as _i6x9uvdm;
import 'statistics_report.dart' as _ieqxldrp;
import 'user_profile.dart' as _ir2mn8w1;
import 'weekly_day_point.dart' as _iiaq8h8d;
import 'weekly_progress_summary.dart' as _i7jl3wlr;
export 'activity_item.dart';
export 'app_exception.dart';
export 'calendar_day_summary.dart';
export 'category_stat.dart';
export 'daily_progress_summary.dart';
export 'dashboard_summary.dart';
export 'habit.dart';
export 'habit_completion.dart';
export 'habit_period_summary.dart';
export 'habit_reminder.dart';
export 'habit_statistics.dart';
export 'habit_with_progress.dart';
export 'monthly_progress_summary.dart';
export 'statistics_report.dart';
export 'user_profile.dart';
export 'weekly_day_point.dart';
export 'weekly_progress_summary.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_irh51hj1.ActivityItem>,
          _is.getType<_it4z223c.AppException>,
          _is.getType<_i3cgjfud.CalendarDaySummary>,
          _is.getType<_iqcq50w2.CategoryStat>,
          _is.getType<_imnwlfvc.DailyProgressSummary>,
          _is.getType<_ijes90i9.DashboardSummary>,
          _is.getType<_ico243dm.Habit>,
          _is.getType<_iaiimrw9.HabitCompletion>,
          _is.getType<_img2wpr8.HabitPeriodSummary>,
          _is.getType<_iilnbqx4.HabitReminder>,
          _is.getType<_i6mwneqt.HabitStatistics>,
          _is.getType<_ihlk801k.HabitWithProgress>,
          _is.getType<_i6x9uvdm.MonthlyProgressSummary>,
          _is.getType<_ieqxldrp.StatisticsReport>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_iiaq8h8d.WeeklyDayPoint>,
          _is.getType<_i7jl3wlr.WeeklyProgressSummary>,
          _is.getType<_irh51hj1.ActivityItem?>,
          _is.getType<_it4z223c.AppException?>,
          _is.getType<_i3cgjfud.CalendarDaySummary?>,
          _is.getType<_iqcq50w2.CategoryStat?>,
          _is.getType<_imnwlfvc.DailyProgressSummary?>,
          _is.getType<_ijes90i9.DashboardSummary?>,
          _is.getType<_ico243dm.Habit?>,
          _is.getType<_iaiimrw9.HabitCompletion?>,
          _is.getType<_img2wpr8.HabitPeriodSummary?>,
          _is.getType<_iilnbqx4.HabitReminder?>,
          _is.getType<_i6mwneqt.HabitStatistics?>,
          _is.getType<_ihlk801k.HabitWithProgress?>,
          _is.getType<_i6x9uvdm.MonthlyProgressSummary?>,
          _is.getType<_ieqxldrp.StatisticsReport?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_iiaq8h8d.WeeklyDayPoint?>,
          _is.getType<_i7jl3wlr.WeeklyProgressSummary?>,
          _is.getType<List<_ihlk801k.HabitWithProgress>>,
          _is.getType<List<_iiaq8h8d.WeeklyDayPoint>>,
          _is.getType<List<_irh51hj1.ActivityItem>>,
          _is.getType<List<int>>,
          _is.getType<List<int>?>,
          _is.getType<List<_iaiimrw9.HabitCompletion>>,
          _is.getType<List<_i3cgjfud.CalendarDaySummary>>,
          _is.getType<List<_img2wpr8.HabitPeriodSummary>>,
          _is.getType<List<_iqcq50w2.CategoryStat>>,
          _is.getType<List<int>>,
          _is.getType<List<int>?>,
          _is.getType<List<_ip46esqj.HabitWithProgress>>,
          _is.getType<List<_icpg7ugy.HabitReminder>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'ActivityItem',
          'AppException',
          'CalendarDaySummary',
          'CategoryStat',
          'DailyProgressSummary',
          'DashboardSummary',
          'Habit',
          'HabitCompletion',
          'HabitPeriodSummary',
          'HabitReminder',
          'HabitStatistics',
          'HabitWithProgress',
          'MonthlyProgressSummary',
          'StatisticsReport',
          'UserProfile',
          'WeeklyDayPoint',
          'WeeklyProgressSummary',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'habit',
      dartName: 'Habit',
      schema: 'public',
      module: 'habit_tracker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'frequencyType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'selectedWeekdays',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<int>?',
        ),
        _isp.ColumnDefinition(
          name: 'weeklyTargetCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'targetCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'unitLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'startDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'check_circle\'',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'habit_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'habit_user_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'habit_completion',
      dartName: 'HabitCompletion',
      schema: 'public',
      module: 'habit_tracker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'habitId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'completedDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'completedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'isCompleted',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'habit_completion_fk_0',
          columns: ['habitId'],
          referenceTable: 'habit',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'habit_completion_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'habitId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'completedDate',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'habit_completion_user_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'completedDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'habit_reminder',
      dartName: 'HabitReminder',
      schema: 'public',
      module: 'habit_tracker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'habitId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'reminderTime',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'daysOfWeek',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<int>?',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'habit_reminder_fk_0',
          columns: ['habitId'],
          referenceTable: 'habit',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'habit_reminder_unique_habit_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'habitId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'habit_reminder_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'habit_user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'habit_tracker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dailyGoalTarget',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'timezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'UTC\'',
        ),
        _isp.ColumnDefinition(
          name: 'notificationsEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'defaultReminderTime',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'08:00\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'habit_user_profile_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'habit_user_profile_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _irh51hj1.ActivityItem) {
      return _irh51hj1.ActivityItem.fromJson(data) as T;
    }
    if (t == _it4z223c.AppException) {
      return _it4z223c.AppException.fromJson(data) as T;
    }
    if (t == _i3cgjfud.CalendarDaySummary) {
      return _i3cgjfud.CalendarDaySummary.fromJson(data) as T;
    }
    if (t == _iqcq50w2.CategoryStat) {
      return _iqcq50w2.CategoryStat.fromJson(data) as T;
    }
    if (t == _imnwlfvc.DailyProgressSummary) {
      return _imnwlfvc.DailyProgressSummary.fromJson(data) as T;
    }
    if (t == _ijes90i9.DashboardSummary) {
      return _ijes90i9.DashboardSummary.fromJson(data) as T;
    }
    if (t == _ico243dm.Habit) {
      return _ico243dm.Habit.fromJson(data) as T;
    }
    if (t == _iaiimrw9.HabitCompletion) {
      return _iaiimrw9.HabitCompletion.fromJson(data) as T;
    }
    if (t == _img2wpr8.HabitPeriodSummary) {
      return _img2wpr8.HabitPeriodSummary.fromJson(data) as T;
    }
    if (t == _iilnbqx4.HabitReminder) {
      return _iilnbqx4.HabitReminder.fromJson(data) as T;
    }
    if (t == _i6mwneqt.HabitStatistics) {
      return _i6mwneqt.HabitStatistics.fromJson(data) as T;
    }
    if (t == _ihlk801k.HabitWithProgress) {
      return _ihlk801k.HabitWithProgress.fromJson(data) as T;
    }
    if (t == _i6x9uvdm.MonthlyProgressSummary) {
      return _i6x9uvdm.MonthlyProgressSummary.fromJson(data) as T;
    }
    if (t == _ieqxldrp.StatisticsReport) {
      return _ieqxldrp.StatisticsReport.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _iiaq8h8d.WeeklyDayPoint) {
      return _iiaq8h8d.WeeklyDayPoint.fromJson(data) as T;
    }
    if (t == _i7jl3wlr.WeeklyProgressSummary) {
      return _i7jl3wlr.WeeklyProgressSummary.fromJson(data) as T;
    }
    if (t == _is.getType<_irh51hj1.ActivityItem?>()) {
      return (data != null ? _irh51hj1.ActivityItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3cgjfud.CalendarDaySummary?>()) {
      return (data != null ? _i3cgjfud.CalendarDaySummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqcq50w2.CategoryStat?>()) {
      return (data != null ? _iqcq50w2.CategoryStat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imnwlfvc.DailyProgressSummary?>()) {
      return (data != null
              ? _imnwlfvc.DailyProgressSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ico243dm.Habit?>()) {
      return (data != null ? _ico243dm.Habit.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iaiimrw9.HabitCompletion?>()) {
      return (data != null ? _iaiimrw9.HabitCompletion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_img2wpr8.HabitPeriodSummary?>()) {
      return (data != null ? _img2wpr8.HabitPeriodSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iilnbqx4.HabitReminder?>()) {
      return (data != null ? _iilnbqx4.HabitReminder.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6mwneqt.HabitStatistics?>()) {
      return (data != null ? _i6mwneqt.HabitStatistics.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihlk801k.HabitWithProgress?>()) {
      return (data != null ? _ihlk801k.HabitWithProgress.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6x9uvdm.MonthlyProgressSummary?>()) {
      return (data != null
              ? _i6x9uvdm.MonthlyProgressSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ieqxldrp.StatisticsReport?>()) {
      return (data != null ? _ieqxldrp.StatisticsReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiaq8h8d.WeeklyDayPoint?>()) {
      return (data != null ? _iiaq8h8d.WeeklyDayPoint.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7jl3wlr.WeeklyProgressSummary?>()) {
      return (data != null
              ? _i7jl3wlr.WeeklyProgressSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_ihlk801k.HabitWithProgress>) {
      return (data as List)
              .map((e) => deserialize<_ihlk801k.HabitWithProgress>(e))
              .toList()
          as T;
    }
    if (t == List<_iiaq8h8d.WeeklyDayPoint>) {
      return (data as List)
              .map((e) => deserialize<_iiaq8h8d.WeeklyDayPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_irh51hj1.ActivityItem>) {
      return (data as List)
              .map((e) => deserialize<_irh51hj1.ActivityItem>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _is.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iaiimrw9.HabitCompletion>) {
      return (data as List)
              .map((e) => deserialize<_iaiimrw9.HabitCompletion>(e))
              .toList()
          as T;
    }
    if (t == List<_i3cgjfud.CalendarDaySummary>) {
      return (data as List)
              .map((e) => deserialize<_i3cgjfud.CalendarDaySummary>(e))
              .toList()
          as T;
    }
    if (t == List<_img2wpr8.HabitPeriodSummary>) {
      return (data as List)
              .map((e) => deserialize<_img2wpr8.HabitPeriodSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_iqcq50w2.CategoryStat>) {
      return (data as List)
              .map((e) => deserialize<_iqcq50w2.CategoryStat>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _is.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ip46esqj.HabitWithProgress>) {
      return (data as List)
              .map((e) => deserialize<_ip46esqj.HabitWithProgress>(e))
              .toList()
          as T;
    }
    if (t == List<_icpg7ugy.HabitReminder>) {
      return (data as List)
              .map((e) => deserialize<_icpg7ugy.HabitReminder>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _irh51hj1.ActivityItem => 'ActivityItem',
      _it4z223c.AppException => 'AppException',
      _i3cgjfud.CalendarDaySummary => 'CalendarDaySummary',
      _iqcq50w2.CategoryStat => 'CategoryStat',
      _imnwlfvc.DailyProgressSummary => 'DailyProgressSummary',
      _ijes90i9.DashboardSummary => 'DashboardSummary',
      _ico243dm.Habit => 'Habit',
      _iaiimrw9.HabitCompletion => 'HabitCompletion',
      _img2wpr8.HabitPeriodSummary => 'HabitPeriodSummary',
      _iilnbqx4.HabitReminder => 'HabitReminder',
      _i6mwneqt.HabitStatistics => 'HabitStatistics',
      _ihlk801k.HabitWithProgress => 'HabitWithProgress',
      _i6x9uvdm.MonthlyProgressSummary => 'MonthlyProgressSummary',
      _ieqxldrp.StatisticsReport => 'StatisticsReport',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _iiaq8h8d.WeeklyDayPoint => 'WeeklyDayPoint',
      _i7jl3wlr.WeeklyProgressSummary => 'WeeklyProgressSummary',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'habit_tracker.',
        '',
      );
    }

    switch (data) {
      case _irh51hj1.ActivityItem():
        return 'ActivityItem';
      case _it4z223c.AppException():
        return 'AppException';
      case _i3cgjfud.CalendarDaySummary():
        return 'CalendarDaySummary';
      case _iqcq50w2.CategoryStat():
        return 'CategoryStat';
      case _imnwlfvc.DailyProgressSummary():
        return 'DailyProgressSummary';
      case _ijes90i9.DashboardSummary():
        return 'DashboardSummary';
      case _ico243dm.Habit():
        return 'Habit';
      case _iaiimrw9.HabitCompletion():
        return 'HabitCompletion';
      case _img2wpr8.HabitPeriodSummary():
        return 'HabitPeriodSummary';
      case _iilnbqx4.HabitReminder():
        return 'HabitReminder';
      case _i6mwneqt.HabitStatistics():
        return 'HabitStatistics';
      case _ihlk801k.HabitWithProgress():
        return 'HabitWithProgress';
      case _i6x9uvdm.MonthlyProgressSummary():
        return 'MonthlyProgressSummary';
      case _ieqxldrp.StatisticsReport():
        return 'StatisticsReport';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _iiaq8h8d.WeeklyDayPoint():
        return 'WeeklyDayPoint';
      case _i7jl3wlr.WeeklyProgressSummary():
        return 'WeeklyProgressSummary';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityItem') {
      return deserialize<_irh51hj1.ActivityItem>(data['data']);
    }
    if (dataClassName == 'AppException') {
      return deserialize<_it4z223c.AppException>(data['data']);
    }
    if (dataClassName == 'CalendarDaySummary') {
      return deserialize<_i3cgjfud.CalendarDaySummary>(data['data']);
    }
    if (dataClassName == 'CategoryStat') {
      return deserialize<_iqcq50w2.CategoryStat>(data['data']);
    }
    if (dataClassName == 'DailyProgressSummary') {
      return deserialize<_imnwlfvc.DailyProgressSummary>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ijes90i9.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'Habit') {
      return deserialize<_ico243dm.Habit>(data['data']);
    }
    if (dataClassName == 'HabitCompletion') {
      return deserialize<_iaiimrw9.HabitCompletion>(data['data']);
    }
    if (dataClassName == 'HabitPeriodSummary') {
      return deserialize<_img2wpr8.HabitPeriodSummary>(data['data']);
    }
    if (dataClassName == 'HabitReminder') {
      return deserialize<_iilnbqx4.HabitReminder>(data['data']);
    }
    if (dataClassName == 'HabitStatistics') {
      return deserialize<_i6mwneqt.HabitStatistics>(data['data']);
    }
    if (dataClassName == 'HabitWithProgress') {
      return deserialize<_ihlk801k.HabitWithProgress>(data['data']);
    }
    if (dataClassName == 'MonthlyProgressSummary') {
      return deserialize<_i6x9uvdm.MonthlyProgressSummary>(data['data']);
    }
    if (dataClassName == 'StatisticsReport') {
      return deserialize<_ieqxldrp.StatisticsReport>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'WeeklyDayPoint') {
      return deserialize<_iiaq8h8d.WeeklyDayPoint>(data['data']);
    }
    if (dataClassName == 'WeeklyProgressSummary') {
      return deserialize<_i7jl3wlr.WeeklyProgressSummary>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('habit_tracker', this);
    _iacs.Protocol().registerHostProtocol('habit_tracker', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ico243dm.Habit:
        return _ico243dm.Habit.t;
      case _iaiimrw9.HabitCompletion:
        return _iaiimrw9.HabitCompletion.t;
      case _iilnbqx4.HabitReminder:
        return _iilnbqx4.HabitReminder.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'habit_tracker';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
