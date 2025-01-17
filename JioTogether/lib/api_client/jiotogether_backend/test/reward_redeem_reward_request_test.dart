import 'package:test/test.dart';
import 'package:openapi/openapi.dart';

// tests for RewardRedeemRewardRequest
void main() {
  final instance = RewardRedeemRewardRequestBuilder();
  // TODO add properties to the builder and call build()

  group(RewardRedeemRewardRequest, () {
    // Points to redeem, format of string should include either minus or plus sign (e.g. \"-10\" or \"+10\")
    // String points
    test('to test the property `points`', () async {
      // TODO
    });

    // Remarks of user reward in json string
    // String remarks
    test('to test the property `remarks`', () async {
      // TODO
    });

    // Reward ID if redeeming a reward
    // String rewardId
    test('to test the property `rewardId`', () async {
      // TODO
    });

    // Status of user reward, either \"PENDING\" or \"CLAIMED\"
    // String status
    test('to test the property `status`', () async {
      // TODO
    });

    // User ID
    // String userId
    test('to test the property `userId`', () async {
      // TODO
    });

  });
}
