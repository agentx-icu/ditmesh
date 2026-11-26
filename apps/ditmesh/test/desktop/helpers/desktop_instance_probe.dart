import 'dart:convert';
import 'dart:io';

import 'package:ditmesh/desktop/desktop_instance.dart';

Future<void> main(List<String> args) async {
  final root = Directory(args.first);
  if (args.length == 2 && args.last == '--lock-only') {
    final file = await File(
      '${root.path}/.desktop.lock',
    ).open(mode: FileMode.append);
    await file.lock(FileLock.exclusive);
    stdout.writeln('locked');
    await stdin.transform(utf8.decoder).first;
    await file.close();
    return;
  }
  final owner = await DesktopInstance.acquire(root);
  if (owner == null) {
    stdout.writeln('secondary');
    return;
  }
  owner.onActivate = () async => stdout.writeln('activated');
  stdout.writeln('owner');
  await stdin.transform(utf8.decoder).first;
  await owner.close();
}
