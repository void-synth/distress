import 'package:workmanager/workmanager.dart';

class BackgroundService {
  static const String taskId = 'distress_background_task';

  static Future<void> initialize() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
  }

  static Future<void> register() async {
    await Workmanager().registerPeriodicTask(taskId, taskId,
        frequency: const Duration(minutes: 15));
  }
}

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // TODO: Poll sensors/triggers or maintain service
    return Future.value(true);
  });
}
