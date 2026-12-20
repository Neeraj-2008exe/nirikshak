import 'dart:typed_data';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';
import 'package:nirikshak_server/src/generated/protocol.dart';
import 'package:nirikshak_server/src/seed/seed.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'inspection_flow_test.dart' show FakeExtractor, createAccount;
import 'test_tools/serverpod_test_tools.dart';

void main() {
  LabelExtractor.override = FakeExtractor();

  withServerpod('Given the dashboard', (sessionBuilder, endpoints) {
    late Session session;
    late TestSessionBuilder asha;
    late TestSessionBuilder ravi;
    late int storeId;

    setUp(() async {
      session = sessionBuilder.build();
      await Seed.ifEmpty(session);
      TestSessionBuilder as(String uuid) => sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(uuid, {}),
      );
      asha = as(await createAccount(session, 'asha@nirikshak.demo'));
      ravi = as(await createAccount(session, 'ravi@nirikshak.demo'));
      storeId = (await Store.db.findFirstRow(session))!.id!;
    });

    /// Runs the full sticker-mock inspection (always potential non-compliance).
    Future<void> flagOnce(TestSessionBuilder who) async {
      final t = await endpoints.inspection.requestUpload(who, storeId);
      await session.storage.storeFile(
        storageId: 'public',
        path: t.path,
        byteData: ByteData.sublistView(Uint8List.fromList([0xFF, 0xD8, 1])),
      );
      final read = await endpoints.inspection.finalizeUpload(
        who,
        t.inspectionId,
      );
      await endpoints.inspection.confirmAndEvaluate(
        who,
        t.inspectionId,
        read.labelFields!,
        null,
      );
    }

    test('leaderboard lists district stores, riskiest first', () async {
      await flagOnce(asha);
      final board = await endpoints.dashboard.leaderboard(asha, 10);
      expect(board, isNotEmpty);
      expect(board.first.id, storeId);
      for (var i = 1; i < board.length; i++) {
        expect(
          board[i - 1].riskScore,
          greaterThanOrEqualTo(board[i].riskScore),
        );
      }
      expect(await endpoints.dashboard.leaderboard(asha, 2), hasLength(2));
    });

    test('one officer flagging twice is not a repeat offender', () async {
      await flagOnce(asha);
      await flagOnce(asha);
      expect(await endpoints.dashboard.repeatOffenders(asha), isEmpty);
    });

    test(
      'two officers flagging the same barcode is a repeat offender',
      () async {
        await flagOnce(asha);
        await flagOnce(ravi);
        final list = await endpoints.dashboard.repeatOffenders(ravi);
        expect(list, hasLength(1));
        expect(list.single.gtin, '8909991000025');
        expect(list.single.flaggedCount, 2);
        expect(list.single.officerCount, 2);
        expect(list.single.brand, isNotEmpty);
      },
    );
  });
}
