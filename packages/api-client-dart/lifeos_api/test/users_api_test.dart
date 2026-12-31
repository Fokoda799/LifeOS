import 'package:test/test.dart';
import 'package:lifeos_api/lifeos_api.dart';


/// tests for UsersApi
void main() {
  final instance = LifeosApi().getUsersApi();

  group(UsersApi, () {
    //Future<UserToolsList200ResponseToolsInner> userToolsAdd(String toolId) async
    test('test userToolsAdd', () async {
      // TODO
    });

    //Future userToolsCancelDataDeletion(String toolId) async
    test('test userToolsCancelDataDeletion', () async {
      // TODO
    });

    //Future<UserToolsList200Response> userToolsList({ String includeRemoved }) async
    test('test userToolsList', () async {
      // TODO
    });

    //Future userToolsRemove(String toolId) async
    test('test userToolsRemove', () async {
      // TODO
    });

    //Future<UserToolsList200ResponseToolsInner> userToolsRequestDataDeletion(String toolId) async
    test('test userToolsRequestDataDeletion', () async {
      // TODO
    });

    // Permanently delete the account and all of its data
    //
    //Future usersDeleteMe(UsersDeleteMeRequest usersDeleteMeRequest) async
    test('test usersDeleteMe', () async {
      // TODO
    });

    // Download everything stored about the signed-in user as JSON
    //
    //Future<UsersExportMe200Response> usersExportMe() async
    test('test usersExportMe', () async {
      // TODO
    });

    // Update the signed-in user's profile and preferences
    //
    //Future<AuthLogin200ResponseUser> usersUpdateMe(UsersUpdateMeRequest usersUpdateMeRequest) async
    test('test usersUpdateMe', () async {
      // TODO
    });

  });
}
