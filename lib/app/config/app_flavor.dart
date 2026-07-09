enum AppFlavor {
  development,
  staging,
  production;

  String get label => switch (this) {
    AppFlavor.development => 'Development',
    AppFlavor.staging => 'Staging',
    AppFlavor.production => 'Production',
  };
}
