import 'package:flutter/material.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';

import '../../app/theme.dart';
import '../../files/gcode_files.dart';
import '../../printers/printer_config.dart';
import '../k1c_icons.dart';

/// Slicer thumbnail served by Moonraker (largest one), with an MDI file icon as fallback (v2/23).
class GcodeThumbnail extends StatelessWidget {
  const GcodeThumbnail({super.key, required this.config, required this.file, required this.size});

  final PrinterConfig config;
  final GCodeFile file;
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = file.bigImagePath;
    final placeholder = Padding(
      padding: EdgeInsets.all(size * .2),
      child: FittedBox(child: Icon(K1cIcons.gcodeFile, color: K1cColors.textSecondary)),
    );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: K1cColors.cardHigh, borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.antiAlias,
      child: path == null
          ? placeholder
          : Image.network(
              GcodeFiles.thumbnailUri(config.host, config.port, path).toString(),
              fit: BoxFit.contain,
              cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
              errorBuilder: (_, _, _) => placeholder,
            ),
    );
  }
}
