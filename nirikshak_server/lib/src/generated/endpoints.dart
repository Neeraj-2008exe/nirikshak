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
import 'dart:typed_data' as _idt;
import 'package:nirikshak_server/src/generated/inspection_context.dart'
    as _ifpz0ahn;
import 'package:nirikshak_server/src/generated/label_field.dart' as _i1xjbdwd;
import 'package:nirikshak_server/src/generated/outcome.dart' as _ikcht1p6;
import 'package:nirikshak_server/src/generated/photo_kind.dart' as _ixhi8dh4;
import 'package:nirikshak_server/src/generated/photo_surface.dart' as _ig8fn843;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../inspections/dashboard_endpoint.dart' as _iv1ow2id;
import '../inspections/inspection_endpoint.dart' as _ilx55gnr;
import '../officers/officer_endpoint.dart' as _ivhfh7de;
import '../rules/rules_endpoint.dart' as _itkkw2y1;
import '../stores/store_endpoint.dart' as _i84pp0dz;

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
      'dashboard': _iv1ow2id.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'inspection': _ilx55gnr.InspectionEndpoint()
        ..initialize(
          server,
          'inspection',
          null,
        ),
      'officer': _ivhfh7de.OfficerEndpoint()
        ..initialize(
          server,
          'officer',
          null,
        ),
      'rules': _itkkw2y1.RulesEndpoint()
        ..initialize(
          server,
          'rules',
          null,
        ),
      'store': _i84pp0dz.StoreEndpoint()
        ..initialize(
          server,
          'store',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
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
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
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
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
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
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'leaderboard': _is.MethodConnector(
          name: 'leaderboard',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iv1ow2id.DashboardEndpoint)
                  .leaderboard(
                    session,
                    params['limit'],
                  ),
        ),
        'repeatOffenders': _is.MethodConnector(
          name: 'repeatOffenders',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _iv1ow2id.DashboardEndpoint)
                  .repeatOffenders(session),
        ),
        'liveFeed': _is.MethodStreamConnector(
          name: 'liveFeed',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['dashboard'] as _iv1ow2id.DashboardEndpoint)
                  .liveFeed(session),
        ),
      },
    );
    connectors['inspection'] = _is.EndpointConnector(
      name: 'inspection',
      endpoint: endpoints['inspection']!,
      methodConnectors: {
        'requestUpload': _is.MethodConnector(
          name: 'requestUpload',
          params: {
            'storeId': _is.ParameterDescription(
              name: 'storeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .requestUpload(
                        session,
                        params['storeId'],
                      ),
        ),
        'finalizeUpload': _is.MethodConnector(
          name: 'finalizeUpload',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .finalizeUpload(
                        session,
                        params['inspectionId'],
                      ),
        ),
        'extractPhotos': _is.MethodConnector(
          name: 'extractPhotos',
          params: {
            'storeId': _is.ParameterDescription(
              name: 'storeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'images': _is.ParameterDescription(
              name: 'images',
              type: _is.getType<List<_idt.ByteData>>(),
              nullable: false,
            ),
            'surfaces': _is.ParameterDescription(
              name: 'surfaces',
              type: _is.getType<List<_ig8fn843.PhotoSurface>>(),
              nullable: false,
            ),
            'kinds': _is.ParameterDescription(
              name: 'kinds',
              type: _is.getType<List<_ixhi8dh4.PhotoKind>>(),
              nullable: false,
            ),
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'context': _is.ParameterDescription(
              name: 'context',
              type: _is.getType<_ifpz0ahn.InspectionContext?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .extractPhotos(
                        session,
                        params['storeId'],
                        params['images'],
                        params['surfaces'],
                        params['kinds'],
                        inspectionId: params['inspectionId'],
                        context: params['context'],
                      ),
        ),
        'photos': _is.MethodConnector(
          name: 'photos',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .photos(
                        session,
                        params['inspectionId'],
                      ),
        ),
        'confirmAndEvaluate': _is.MethodConnector(
          name: 'confirmAndEvaluate',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'confirmed': _is.ParameterDescription(
              name: 'confirmed',
              type: _is.getType<List<_i1xjbdwd.LabelField>>(),
              nullable: false,
            ),
            'measuredNetQty': _is.ParameterDescription(
              name: 'measuredNetQty',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'context': _is.ParameterDescription(
              name: 'context',
              type: _is.getType<_ifpz0ahn.InspectionContext?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .confirmAndEvaluate(
                        session,
                        params['inspectionId'],
                        params['confirmed'],
                        params['measuredNetQty'],
                        context: params['context'],
                      ),
        ),
        'get': _is.MethodConnector(
          name: 'get',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint).get(
                    session,
                    params['inspectionId'],
                  ),
        ),
        'gallery': _is.MethodConnector(
          name: 'gallery',
          params: {
            'storeId': _is.ParameterDescription(
              name: 'storeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'outcome': _is.ParameterDescription(
              name: 'outcome',
              type: _is.getType<_ikcht1p6.Outcome?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _ilx55gnr.InspectionEndpoint)
                      .gallery(
                        session,
                        params['storeId'],
                        params['outcome'],
                        params['limit'],
                        params['offset'],
                      ),
        ),
      },
    );
    connectors['officer'] = _is.EndpointConnector(
      name: 'officer',
      endpoint: endpoints['officer']!,
      methodConnectors: {
        'me': _is.MethodConnector(
          name: 'me',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['officer'] as _ivhfh7de.OfficerEndpoint).me(
                session,
              ),
        ),
      },
    );
    connectors['rules'] = _is.EndpointConnector(
      name: 'rules',
      endpoint: endpoints['rules']!,
      methodConnectors: {
        'active': _is.MethodConnector(
          name: 'active',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rules'] as _itkkw2y1.RulesEndpoint).active(
                session,
              ),
        ),
        'history': _is.MethodConnector(
          name: 'history',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rules'] as _itkkw2y1.RulesEndpoint)
                  .history(session),
        ),
        'publish': _is.MethodConnector(
          name: 'publish',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'paramsByCode': _is.ParameterDescription(
              name: 'paramsByCode',
              type: _is.getType<Map<String, String>>(),
              nullable: false,
            ),
            'enabledByCode': _is.ParameterDescription(
              name: 'enabledByCode',
              type: _is.getType<Map<String, bool>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rules'] as _itkkw2y1.RulesEndpoint).publish(
                    session,
                    params['title'],
                    params['paramsByCode'],
                    params['enabledByCode'],
                  ),
        ),
      },
    );
    connectors['store'] = _is.EndpointConnector(
      name: 'store',
      endpoint: endpoints['store']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['store'] as _i84pp0dz.StoreEndpoint).list(session),
        ),
      },
    );
  }
}
