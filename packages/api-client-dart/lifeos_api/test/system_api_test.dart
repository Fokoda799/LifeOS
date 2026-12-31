import 'package:test/test.dart';
import 'package:lifeos_api/lifeos_api.dart';


/// tests for SystemApi
void main() {
  final instance = LifeosApi().getSystemApi();

  group(SystemApi, () {
    //Future healthCheck() async
    test('test healthCheck', () async {
      // TODO
    });

  });
}
