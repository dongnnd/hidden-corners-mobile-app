import 'app/bootstrap/app_bootstrap.dart';
import 'app/config/app_flavor_config.dart';

Future<void> main() async {
  await bootstrap(flavorConfig: AppFlavorConfig.development());
}
