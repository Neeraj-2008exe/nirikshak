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
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:nirikshak_client/src/protocol/inspection.dart' as _ibqoah1z;
import 'package:nirikshak_client/src/protocol/inspection_context.dart'
    as _i9okxfvg;
import 'package:nirikshak_client/src/protocol/inspection_event.dart'
    as _if4szwkn;
import 'package:nirikshak_client/src/protocol/inspection_photo.dart'
    as _ix8eqc4s;
import 'package:nirikshak_client/src/protocol/inspection_result.dart'
    as _ikq1fk8g;
import 'package:nirikshak_client/src/protocol/label_field.dart' as _iuiy0lhj;
import 'package:nirikshak_client/src/protocol/officer.dart' as _icnd6yje;
import 'package:nirikshak_client/src/protocol/outcome.dart' as _izyhty3x;
import 'package:nirikshak_client/src/protocol/photo_kind.dart' as _is7oqt1h;
import 'package:nirikshak_client/src/protocol/photo_surface.dart' as _i81vq5cy;
import 'package:nirikshak_client/src/protocol/repeat_offender.dart'
    as _ixcilw1h;
import 'package:nirikshak_client/src/protocol/rule_set.dart' as _ijtrgyx8;
import 'package:nirikshak_client/src/protocol/store.dart' as _ixpk71hi;
import 'package:nirikshak_client/src/protocol/upload_ticket.dart' as _iyb4t7a7;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Live feed shared by every phone and the web dashboard.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  _ida.Stream<_if4szwkn.InspectionEvent> liveFeed() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_if4szwkn.InspectionEvent>,
        _if4szwkn.InspectionEvent
      >(
        'dashboard',
        'liveFeed',
        {},
        {},
      );

  /// Stores in the officer's district, riskiest first (ties by id).
  /// [limit] is clamped to 1..50.
  _ida.Future<List<_ixpk71hi.Store>> leaderboard(int limit) =>
      caller.callServerEndpoint<List<_ixpk71hi.Store>>(
        'dashboard',
        'leaderboard',
        {'limit': limit},
      );

  /// Barcodes flagged as potential non-compliance at least twice, by at
  /// least two different officers, in the officer's district.
  /// One officer repeating a scan is not enough to call it a pattern.
  _ida.Future<List<_ixcilw1h.RepeatOffender>> repeatOffenders() =>
      caller.callServerEndpoint<List<_ixcilw1h.RepeatOffender>>(
        'dashboard',
        'repeatOffenders',
        {},
      );
}

/// Photo upload, label read, officer confirmation and rule evaluation.
/// {@category Endpoint}
class EndpointInspection extends _isc.EndpointRef {
  EndpointInspection(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'inspection';

  _ida.Future<_iyb4t7a7.UploadTicket> requestUpload(int storeId) =>
      caller.callServerEndpoint<_iyb4t7a7.UploadTicket>(
        'inspection',
        'requestUpload',
        {'storeId': storeId},
      );

  /// Verifies the upload and has Claude read the label. Never throws on a
  /// failed read: the inspection comes back as extractionFailed so the
  /// officer can enter the fields by hand.
  _ida.Future<_ibqoah1z.Inspection> finalizeUpload(int inspectionId) =>
      caller.callServerEndpoint<_ibqoah1z.Inspection>(
        'inspection',
        'finalizeUpload',
        {'inspectionId': inspectionId},
      );

  /// Uploads 1..6 photos of the same pack, stores every photo as an
  /// [InspectionPhoto], and runs one multi-image extraction call.
  ///
  /// When [inspectionId] is provided ("Capture more"), the new photos are
  /// appended to that existing inspection, ALL photos for the inspection are
  /// re-sent together to Gemini/Claude, and officer-verified fields are kept.
  _ida.Future<_ibqoah1z.Inspection> extractPhotos(
    int storeId,
    List<_idt.ByteData> images,
    List<_i81vq5cy.PhotoSurface> surfaces,
    List<_is7oqt1h.PhotoKind> kinds, {
    int? inspectionId,
    _i9okxfvg.InspectionContext? context,
  }) => caller.callServerEndpoint<_ibqoah1z.Inspection>(
    'inspection',
    'extractPhotos',
    {
      'storeId': storeId,
      'images': images,
      'surfaces': surfaces,
      'kinds': kinds,
      'inspectionId': inspectionId,
      'context': context,
    },
  );

  /// Returns all stored photos for [inspectionId] ordered by [photoIndex].
  _ida.Future<List<_ix8eqc4s.InspectionPhoto>> photos(int inspectionId) =>
      caller.callServerEndpoint<List<_ix8eqc4s.InspectionPhoto>>(
        'inspection',
        'photos',
        {'inspectionId': inspectionId},
      );

  _ida.Future<_ikq1fk8g.InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<_iuiy0lhj.LabelField> confirmed,
    double? measuredNetQty, {
    _i9okxfvg.InspectionContext? context,
  }) => caller.callServerEndpoint<_ikq1fk8g.InspectionResult>(
    'inspection',
    'confirmAndEvaluate',
    {
      'inspectionId': inspectionId,
      'confirmed': confirmed,
      'measuredNetQty': measuredNetQty,
      'context': context,
    },
  );

  _ida.Future<_ikq1fk8g.InspectionResult> get(int inspectionId) =>
      caller.callServerEndpoint<_ikq1fk8g.InspectionResult>(
        'inspection',
        'get',
        {'inspectionId': inspectionId},
      );

  /// Evaluated inspections in the officer's district, newest first.
  _ida.Future<List<_if4szwkn.InspectionEvent>> gallery(
    int? storeId,
    _izyhty3x.Outcome? outcome,
    int limit,
    int offset,
  ) => caller.callServerEndpoint<List<_if4szwkn.InspectionEvent>>(
    'inspection',
    'gallery',
    {
      'storeId': storeId,
      'outcome': outcome,
      'limit': limit,
      'offset': offset,
    },
  );
}

/// The signed-in officer's own profile.
/// {@category Endpoint}
class EndpointOfficer extends _isc.EndpointRef {
  EndpointOfficer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'officer';

  /// Returns the officer linked to the signed-in account.
  _ida.Future<_icnd6yje.Officer> me() =>
      caller.callServerEndpoint<_icnd6yje.Officer>(
        'officer',
        'me',
        {},
      );
}

/// Rules as versioned data. A supervisor publishes a new version; every
/// inspection keeps the version it was judged under, so old verdicts never
/// change.
/// {@category Endpoint}
class EndpointRules extends _isc.EndpointRef {
  EndpointRules(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rules';

  /// The active rule set with its rules (code order).
  _ida.Future<_ijtrgyx8.RuleSet> active() =>
      caller.callServerEndpoint<_ijtrgyx8.RuleSet>(
        'rules',
        'active',
        {},
      );

  /// Every published version, newest first, without rules.
  _ida.Future<List<_ijtrgyx8.RuleSet>> history() =>
      caller.callServerEndpoint<List<_ijtrgyx8.RuleSet>>(
        'rules',
        'history',
        {},
      );

  /// Publishes version n+1: a copy of the active rules with [paramsByCode]
  /// (rule code → JSON object) replacing those rules' parameters, and
  /// [enabledByCode] switching rules on or off. Supervisors only.
  _ida.Future<_ijtrgyx8.RuleSet> publish(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) => caller.callServerEndpoint<_ijtrgyx8.RuleSet>(
    'rules',
    'publish',
    {
      'title': title,
      'paramsByCode': paramsByCode,
      'enabledByCode': enabledByCode,
    },
  );
}

/// Shops that officers inspect.
/// {@category Endpoint}
class EndpointStore extends _isc.EndpointRef {
  EndpointStore(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'store';

  /// Stores in the signed-in officer's district, sorted by name.
  _ida.Future<List<_ixpk71hi.Store>> list() =>
      caller.callServerEndpoint<List<_ixpk71hi.Store>>(
        'store',
        'list',
        {},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointDashboard dashboard = EndpointDashboard(this);

  late final EndpointInspection inspection = EndpointInspection(this);

  late final EndpointOfficer officer = EndpointOfficer(this);

  late final EndpointRules rules = EndpointRules(this);

  late final EndpointStore store = EndpointStore(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'dashboard': dashboard,
    'inspection': inspection,
    'officer': officer,
    'rules': rules,
    'store': store,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
