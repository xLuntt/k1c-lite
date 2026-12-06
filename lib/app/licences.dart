import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Adds the licences of material copied outside pub packages to Configurações → "Licenças de código aberto": the
/// vendored MDI font (v2/23) and the Mobileraker Pro code the camera signalling was adapted from
/// (`lib/camera/`). Pub packages register theirs automatically; files copied into `assets/` do not.
void registerAssetLicences() => LicenseRegistry.addLicense(() async* {
  final text = await rootBundle.loadString('assets/fonts/MDI-LICENSE.md');
  yield LicenseEntryWithLineBreaks(const ['Material Design Icons (Pictogrammers)'], text);
  final pro = await rootBundle.loadString('assets/licenses/MOBILERAKER-PRO-LICENSE.md');
  yield LicenseEntryWithLineBreaks(const ['Mobileraker Pro (camera signalling)'], pro);
});
