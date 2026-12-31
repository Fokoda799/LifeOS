import 'package:test/test.dart';
import 'package:lifeos_api/lifeos_api.dart';


/// tests for FeedbackApi
void main() {
  final instance = LifeosApi().getFeedbackApi();

  group(FeedbackApi, () {
    // Send feedback about the app (beta)
    //
    //Future<FeedbackCreate201Response> feedbackCreate(FeedbackCreateRequest feedbackCreateRequest) async
    test('test feedbackCreate', () async {
      // TODO
    });

  });
}
