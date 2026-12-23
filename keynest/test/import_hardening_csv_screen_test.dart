import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/ui/screens/keynest_csv_import_screen.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'util/test_util.mocks.dart';

void main() {
  testWidgets(
    'the column mapping cards never show secrets from the file in clear text',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      final file = KdbxFormat().create(
        Credentials.composite(ProtectedValue.fromString('pass'), null),
        'Screen Vault',
      );
      final mockBloc = MockKdbxBloc();
      when(mockBloc.openedFilesKdbx).thenReturn([file]);
      when(mockBloc.openedFiles).thenReturn(OpenedKdbxFiles({}));
      when(mockBloc.openedFilesWithSources).thenReturn([]);

      const sampleCsv =
          'Title,Username,Password,login_totp,Api Secret\n'
          'Server1,admin,Sup3rS3cret!,JBSWY3DPEHPK3PXP,tok_live_123\n';
      final rows = KeyNestImportExportService.parseCsv(sampleCsv);

      await tester.pumpWidget(
        MaterialApp(
          home: Provider<KdbxBloc>.value(
            value: mockBloc,
            child: KeyNestCsvImportScreen(
              fileName: 'passwords.csv',
              csvText: sampleCsv,
              parsedRows: rows,
              initialDestination: KeyNestDestination(
                file: file,
                group: file.body.rootGroup,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Custom Mapping'));
      await tester.pumpAndSettle();

      // Non-secret samples are still shown to help with the mapping ...
      expect(find.text('Sample: "admin"'), findsOneWidget);
      // ... but no secret appears anywhere on the screen.
      for (final secret in ['Sup3rS3cret!', 'JBSWY3DPEHPK3PXP', 'tok_live_123']) {
        expect(find.textContaining(secret, findRichText: true), findsNothing);
      }
    },
  );
}
