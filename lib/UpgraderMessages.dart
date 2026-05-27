import 'package:upgrader/upgrader.dart';

class CustomUpgraderMessages extends UpgraderMessages {
  @override
  String? message(UpgraderMessage messageKey) {
    switch (messageKey) {
      case UpgraderMessage.body:
        return 'Una nueva versión está disponible. Por favor, actualiza la App para obtener la ultima version.';
      case UpgraderMessage.buttonTitleUpdate:
        return 'Actualizar ahora';
      case UpgraderMessage.buttonTitleLater:
        return 'Recordarme más tarde';
      case UpgraderMessage.buttonTitleIgnore:
        return 'Ignorar actualización';
      default:
        return super.message(messageKey);
    }
  }
}
