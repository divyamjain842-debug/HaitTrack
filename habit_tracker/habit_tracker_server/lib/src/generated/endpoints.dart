/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/completion_endpoint.dart' as _icz5k0mp;
import '../endpoints/dashboard_endpoint.dart' as _ibmx856o;
import '../endpoints/habit_auth_endpoint.dart' as _i28hp4at;
import '../endpoints/habit_endpoint.dart' as _iaqc1dez;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/reminder_endpoint.dart' as _ixg1zk1k;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'completion': _icz5k0mp.CompletionEndpoint()
        ..initialize(
          server,
          'completion',
          null,
        ),
      'dashboard': _ibmx856o.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'habitAuth': _i28hp4at.HabitAuthEndpoint()
        ..initialize(
          server,
          'habitAuth',
          null,
        ),
      'habit': _iaqc1dez.HabitEndpoint()
        ..initialize(
          server,
          'habit',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'reminder': _ixg1zk1k.ReminderEndpoint()
        ..initialize(
          server,
          'reminder',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['completion'] = _is.EndpointConnector(
      name: 'completion',
      endpoint: endpoints['completion']!,
      methodConnectors: {
        'markCompleted': _is.MethodConnector(
          name: 'markCompleted',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incrementBy': _is.ParameterDescription(
              name: 'incrementBy',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .markCompleted(
                        session,
                        habitId: params['habitId'],
                        date: params['date'],
                        incrementBy: params['incrementBy'],
                        note: params['note'],
                      ),
        ),
        'undoCompletion': _is.MethodConnector(
          name: 'undoCompletion',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'removeAll': _is.ParameterDescription(
              name: 'removeAll',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .undoCompletion(
                        session,
                        habitId: params['habitId'],
                        date: params['date'],
                        removeAll: params['removeAll'],
                      ),
        ),
        'updateNote': _is.MethodConnector(
          name: 'updateNote',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .updateNote(
                        session,
                        habitId: params['habitId'],
                        date: params['date'],
                        note: params['note'],
                      ),
        ),
        'getDailyProgress': _is.MethodConnector(
          name: 'getDailyProgress',
          params: {
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .getDailyProgress(
                        session,
                        date: params['date'],
                        todayDate: params['todayDate'],
                      ),
        ),
        'getWeeklyProgress': _is.MethodConnector(
          name: 'getWeeklyProgress',
          params: {
            'referenceDate': _is.ParameterDescription(
              name: 'referenceDate',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .getWeeklyProgress(
                        session,
                        referenceDate: params['referenceDate'],
                        todayDate: params['todayDate'],
                      ),
        ),
        'getMonthlyProgress': _is.MethodConnector(
          name: 'getMonthlyProgress',
          params: {
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'month': _is.ParameterDescription(
              name: 'month',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['completion'] as _icz5k0mp.CompletionEndpoint)
                      .getMonthlyProgress(
                        session,
                        year: params['year'],
                        month: params['month'],
                        todayDate: params['todayDate'],
                      ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getDashboardSummary': _is.MethodConnector(
          name: 'getDashboardSummary',
          params: {
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _ibmx856o.DashboardEndpoint)
                  .getDashboardSummary(
                    session,
                    todayDate: params['todayDate'],
                  ),
        ),
        'getStatisticsReport': _is.MethodConnector(
          name: 'getStatisticsReport',
          params: {
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _ibmx856o.DashboardEndpoint)
                  .getStatisticsReport(
                    session,
                    todayDate: params['todayDate'],
                  ),
        ),
      },
    );
    connectors['habitAuth'] = _is.EndpointConnector(
      name: 'habitAuth',
      endpoint: endpoints['habitAuth']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['habitAuth'] as _i28hp4at.HabitAuthEndpoint)
                  .register(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    password: params['password'],
                    timezone: params['timezone'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['habitAuth'] as _i28hp4at.HabitAuthEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'logout': _is.MethodConnector(
          name: 'logout',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['habitAuth'] as _i28hp4at.HabitAuthEndpoint)
                  .logout(session),
        ),
      },
    );
    connectors['habit'] = _is.EndpointConnector(
      name: 'habit',
      endpoint: endpoints['habit']!,
      methodConnectors: {
        'createHabit': _is.MethodConnector(
          name: 'createHabit',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'frequencyType': _is.ParameterDescription(
              name: 'frequencyType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'selectedWeekdays': _is.ParameterDescription(
              name: 'selectedWeekdays',
              type: _is.getType<List<int>?>(),
              nullable: true,
            ),
            'weeklyTargetCount': _is.ParameterDescription(
              name: 'weeklyTargetCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetCount': _is.ParameterDescription(
              name: 'targetCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'unitLabel': _is.ParameterDescription(
              name: 'unitLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'startDate': _is.ParameterDescription(
              name: 'startDate',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'enableReminder': _is.ParameterDescription(
              name: 'enableReminder',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reminderTime': _is.ParameterDescription(
              name: 'reminderTime',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'reminderMessage': _is.ParameterDescription(
              name: 'reminderMessage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['habit'] as _iaqc1dez.HabitEndpoint).createHabit(
                    session,
                    name: params['name'],
                    description: params['description'],
                    category: params['category'],
                    frequencyType: params['frequencyType'],
                    selectedWeekdays: params['selectedWeekdays'],
                    weeklyTargetCount: params['weeklyTargetCount'],
                    targetCount: params['targetCount'],
                    unitLabel: params['unitLabel'],
                    startDate: params['startDate'],
                    colorHex: params['colorHex'],
                    iconName: params['iconName'],
                    enableReminder: params['enableReminder'],
                    reminderTime: params['reminderTime'],
                    reminderMessage: params['reminderMessage'],
                  ),
        ),
        'updateHabit': _is.MethodConnector(
          name: 'updateHabit',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'frequencyType': _is.ParameterDescription(
              name: 'frequencyType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'selectedWeekdays': _is.ParameterDescription(
              name: 'selectedWeekdays',
              type: _is.getType<List<int>?>(),
              nullable: true,
            ),
            'weeklyTargetCount': _is.ParameterDescription(
              name: 'weeklyTargetCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetCount': _is.ParameterDescription(
              name: 'targetCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'unitLabel': _is.ParameterDescription(
              name: 'unitLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'startDate': _is.ParameterDescription(
              name: 'startDate',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['habit'] as _iaqc1dez.HabitEndpoint).updateHabit(
                    session,
                    habitId: params['habitId'],
                    name: params['name'],
                    description: params['description'],
                    category: params['category'],
                    frequencyType: params['frequencyType'],
                    selectedWeekdays: params['selectedWeekdays'],
                    weeklyTargetCount: params['weeklyTargetCount'],
                    targetCount: params['targetCount'],
                    unitLabel: params['unitLabel'],
                    startDate: params['startDate'],
                    colorHex: params['colorHex'],
                    iconName: params['iconName'],
                    isActive: params['isActive'],
                  ),
        ),
        'toggleHabitActive': _is.MethodConnector(
          name: 'toggleHabitActive',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['habit'] as _iaqc1dez.HabitEndpoint)
                  .toggleHabitActive(
                    session,
                    params['habitId'],
                    params['isActive'],
                  ),
        ),
        'deleteHabit': _is.MethodConnector(
          name: 'deleteHabit',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['habit'] as _iaqc1dez.HabitEndpoint).deleteHabit(
                    session,
                    params['habitId'],
                  ),
        ),
        'getHabits': _is.MethodConnector(
          name: 'getHabits',
          params: {
            'activeOnly': _is.ParameterDescription(
              name: 'activeOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['habit'] as _iaqc1dez.HabitEndpoint).getHabits(
                    session,
                    activeOnly: params['activeOnly'],
                    category: params['category'],
                    todayDate: params['todayDate'],
                  ),
        ),
        'getHabitDetails': _is.MethodConnector(
          name: 'getHabitDetails',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['habit'] as _iaqc1dez.HabitEndpoint)
                  .getHabitDetails(
                    session,
                    params['habitId'],
                    todayDate: params['todayDate'],
                  ),
        ),
        'getHabitStatistics': _is.MethodConnector(
          name: 'getHabitStatistics',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'todayDate': _is.ParameterDescription(
              name: 'todayDate',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['habit'] as _iaqc1dez.HabitEndpoint)
                  .getHabitStatistics(
                    session,
                    params['habitId'],
                    todayDate: params['todayDate'],
                  ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getProfile(session),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'dailyGoalTarget': _is.ParameterDescription(
              name: 'dailyGoalTarget',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'timezone': _is.ParameterDescription(
              name: 'timezone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notificationsEnabled': _is.ParameterDescription(
              name: 'notificationsEnabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'defaultReminderTime': _is.ParameterDescription(
              name: 'defaultReminderTime',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateProfile(
                    session,
                    fullName: params['fullName'],
                    bio: params['bio'],
                    dailyGoalTarget: params['dailyGoalTarget'],
                    timezone: params['timezone'],
                    notificationsEnabled: params['notificationsEnabled'],
                    defaultReminderTime: params['defaultReminderTime'],
                  ),
        ),
      },
    );
    connectors['reminder'] = _is.EndpointConnector(
      name: 'reminder',
      endpoint: endpoints['reminder']!,
      methodConnectors: {
        'getReminders': _is.MethodConnector(
          name: 'getReminders',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reminder'] as _ixg1zk1k.ReminderEndpoint)
                  .getReminders(session),
        ),
        'upsertReminder': _is.MethodConnector(
          name: 'upsertReminder',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reminderTime': _is.ParameterDescription(
              name: 'reminderTime',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isEnabled': _is.ParameterDescription(
              name: 'isEnabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'daysOfWeek': _is.ParameterDescription(
              name: 'daysOfWeek',
              type: _is.getType<List<int>?>(),
              nullable: true,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reminder'] as _ixg1zk1k.ReminderEndpoint)
                  .upsertReminder(
                    session,
                    habitId: params['habitId'],
                    reminderTime: params['reminderTime'],
                    isEnabled: params['isEnabled'],
                    daysOfWeek: params['daysOfWeek'],
                    message: params['message'],
                  ),
        ),
        'deleteReminder': _is.MethodConnector(
          name: 'deleteReminder',
          params: {
            'habitId': _is.ParameterDescription(
              name: 'habitId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reminder'] as _ixg1zk1k.ReminderEndpoint)
                  .deleteReminder(
                    session,
                    params['habitId'],
                  ),
        ),
      },
    );
  }
}
