import 'dart:io';

import 'package:path/path.dart' as p;

import 'atomic_json_file.dart';
import 'file_trainer_store.dart';
import 'training_doc_store.dart';
import 'training_settings_store.dart';

/// Uses the runtime codecs when selecting the source of a training document
/// for an identity backup. The archive keeps the document's primary name.
Future<File?> trainingBackupSource(String relative, File primary) =>
    switch (relative) {
      'training/progress.json' => FileTrainerStore(primary).backupSource(),
      'training/settings.json' => FileTrainingSettingsStore(
        primary,
      ).backupSource(),
      _ when p.url.dirname(relative) == 'training/docs' => FileTrainingDocStore(
        primary.parent,
      ).backupSource(p.url.basenameWithoutExtension(relative)),
      _ => AtomicJsonFile(primary).backupSource((document) => document),
    };
