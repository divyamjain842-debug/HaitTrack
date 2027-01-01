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
import 'package:habit_tracker_client/src/protocol/habit_reminder.dart'
    as _inrc1ih4;
import 'package:habit_tracker_client/src/protocol/habit_with_progress.dart'
    as _icwegbrq;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_irh51hj1.ActivityItem>,
          _isc.getType<_it4z223c.AppException>,
          _isc.getType<_i3cgjfud.CalendarDaySummary>,
          _isc.getType<_iqcq50w2.CategoryStat>,
          _isc.getType<_imnwlfvc.DailyProgressSummary>,
          _isc.getType<_ijes90i9.DashboardSummary>,
          _isc.getType<_ico243dm.Habit>,
          _isc.getType<_iaiimrw9.HabitCompletion>,
          _isc.getType<_img2wpr8.HabitPeriodSummary>,
          _isc.getType<_iilnbqx4.HabitReminder>,
          _isc.getType<_i6mwneqt.HabitStatistics>,
          _isc.getType<_ihlk801k.HabitWithProgress>,
          _isc.getType<_i6x9uvdm.MonthlyProgressSummary>,
          _isc.getType<_ieqxldrp.StatisticsReport>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_iiaq8h8d.WeeklyDayPoint>,
          _isc.getType<_i7jl3wlr.WeeklyProgressSummary>,
          _isc.getType<_irh51hj1.ActivityItem?>,
          _isc.getType<_it4z223c.AppException?>,
          _isc.getType<_i3cgjfud.CalendarDaySummary?>,
          _isc.getType<_iqcq50w2.CategoryStat?>,
          _isc.getType<_imnwlfvc.DailyProgressSummary?>,
          _isc.getType<_ijes90i9.DashboardSummary?>,
          _isc.getType<_ico243dm.Habit?>,
          _isc.getType<_iaiimrw9.HabitCompletion?>,
          _isc.getType<_img2wpr8.HabitPeriodSummary?>,
          _isc.getType<_iilnbqx4.HabitReminder?>,
          _isc.getType<_i6mwneqt.HabitStatistics?>,
          _isc.getType<_ihlk801k.HabitWithProgress?>,
          _isc.getType<_i6x9uvdm.MonthlyProgressSummary?>,
          _isc.getType<_ieqxldrp.StatisticsReport?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_iiaq8h8d.WeeklyDayPoint?>,
          _isc.getType<_i7jl3wlr.WeeklyProgressSummary?>,
          _isc.getType<List<_ihlk801k.HabitWithProgress>>,
          _isc.getType<List<_iiaq8h8d.WeeklyDayPoint>>,
          _isc.getType<List<_irh51hj1.ActivityItem>>,
          _isc.getType<List<int>>,
          _isc.getType<List<int>?>,
          _isc.getType<List<_iaiimrw9.HabitCompletion>>,
          _isc.getType<List<_i3cgjfud.CalendarDaySummary>>,
          _isc.getType<List<_img2wpr8.HabitPeriodSummary>>,
          _isc.getType<List<_iqcq50w2.CategoryStat>>,
          _isc.getType<List<int>>,
          _isc.getType<List<int>?>,
          _isc.getType<List<_icwegbrq.HabitWithProgress>>,
          _isc.getType<List<_inrc1ih4.HabitReminder>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_irh51hj1.ActivityItem?>()) {
      return (data != null ? _irh51hj1.ActivityItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it4z223c.AppException?>()) {
      return (data != null ? _it4z223c.AppException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3cgjfud.CalendarDaySummary?>()) {
      return (data != null ? _i3cgjfud.CalendarDaySummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqcq50w2.CategoryStat?>()) {
      return (data != null ? _iqcq50w2.CategoryStat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imnwlfvc.DailyProgressSummary?>()) {
      return (data != null
              ? _imnwlfvc.DailyProgressSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijes90i9.DashboardSummary?>()) {
      return (data != null ? _ijes90i9.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ico243dm.Habit?>()) {
      return (data != null ? _ico243dm.Habit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaiimrw9.HabitCompletion?>()) {
      return (data != null ? _iaiimrw9.HabitCompletion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_img2wpr8.HabitPeriodSummary?>()) {
      return (data != null ? _img2wpr8.HabitPeriodSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iilnbqx4.HabitReminder?>()) {
      return (data != null ? _iilnbqx4.HabitReminder.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6mwneqt.HabitStatistics?>()) {
      return (data != null ? _i6mwneqt.HabitStatistics.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihlk801k.HabitWithProgress?>()) {
      return (data != null ? _ihlk801k.HabitWithProgress.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6x9uvdm.MonthlyProgressSummary?>()) {
      return (data != null
              ? _i6x9uvdm.MonthlyProgressSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ieqxldrp.StatisticsReport?>()) {
      return (data != null ? _ieqxldrp.StatisticsReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiaq8h8d.WeeklyDayPoint?>()) {
      return (data != null ? _iiaq8h8d.WeeklyDayPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7jl3wlr.WeeklyProgressSummary?>()) {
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
    if (t == _isc.getType<List<int>?>()) {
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
    if (t == _isc.getType<List<int>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<int>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_icwegbrq.HabitWithProgress>) {
      return (data as List)
              .map((e) => deserialize<_icwegbrq.HabitWithProgress>(e))
              .toList()
          as T;
    }
    if (t == List<_inrc1ih4.HabitReminder>) {
      return (data as List)
              .map((e) => deserialize<_inrc1ih4.HabitReminder>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('habit_tracker', this);
    _iacc.Protocol().registerHostProtocol('habit_tracker', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
