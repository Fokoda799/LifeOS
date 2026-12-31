import 'package:test/test.dart';
import 'package:lifeos_api/lifeos_api.dart';


/// tests for AuthApi
void main() {
  final instance = LifeosApi().getAuthApi();

  group(AuthApi, () {
    // Sign in with email and password
    //
    //Future<AuthLogin200Response> authLogin(AuthLoginRequest authLoginRequest, { String xClient }) async
    test('test authLogin', () async {
      // TODO
    });

    // Revoke the refresh token and clear cookies
    //
    //Future authLogout(AuthRefreshRequest authRefreshRequest) async
    test('test authLogout', () async {
      // TODO
    });

    // Get the signed-in user
    //
    //Future<AuthLogin200ResponseUser> authMe() async
    test('test authMe', () async {
      // TODO
    });

    // Email a password reset code (always answers 202)
    //
    //Future<AuthRegisterStart202Response> authPasswordForgot(AuthRegisterStartRequest authRegisterStartRequest) async
    test('test authPasswordForgot', () async {
      // TODO
    });

    // Set a new password and sign out every session
    //
    //Future authPasswordReset(AuthPasswordResetRequest authPasswordResetRequest) async
    test('test authPasswordReset', () async {
      // TODO
    });

    // Check the reset code, get a 15-minute reset token
    //
    //Future<AuthRegisterVerify200Response> authPasswordVerify(AuthRegisterVerifyRequest authRegisterVerifyRequest) async
    test('test authPasswordVerify', () async {
      // TODO
    });

    // Rotate the refresh token and get a new access token
    //
    //Future<AuthLogin200Response> authRefresh(AuthRefreshRequest authRefreshRequest, { String xClient }) async
    test('test authRefresh', () async {
      // TODO
    });

    //Future<AuthLogin200Response> authRegisterComplete(AuthRegisterCompleteRequest authRegisterCompleteRequest, { String xClient }) async
    test('test authRegisterComplete', () async {
      // TODO
    });

    // Step 1: email a verification code (always answers 202)
    //
    //Future<AuthRegisterStart202Response> authRegisterStart(AuthRegisterStartRequest authRegisterStartRequest) async
    test('test authRegisterStart', () async {
      // TODO
    });

    // Step 2: check the code, get a 15-minute registration token
    //
    //Future<AuthRegisterVerify200Response> authRegisterVerify(AuthRegisterVerifyRequest authRegisterVerifyRequest) async
    test('test authRegisterVerify', () async {
      // TODO
    });

  });
}
