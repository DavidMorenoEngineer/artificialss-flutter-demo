import 'package:injectable/injectable.dart';

import '../../domain/entities/chat_message.dart';
import '../../domain/entities/lab_event.dart';
import 'lab_engine.dart';

/// Seam for the model behind the lab assistant. The default is the offline
/// [LabEngine]; a remote LLM client would implement the same interface.
abstract interface class LabDataSource {
  Stream<LabEvent> reply(List<ChatMessage> history);
}

@LazySingleton(as: LabDataSource)
class ScriptedLabDataSource implements LabDataSource {
  ScriptedLabDataSource();

  final LabEngine _engine = const LabEngine();

  @override
  Stream<LabEvent> reply(List<ChatMessage> history) => _engine.reply(history);
}
