class EnvConfig {
  const EnvConfig._();

  static const appVersionTimestanp =
      String.fromEnvironment('VERSION_TIMESTAMP', defaultValue: '220404_0930');

  // static final String rootUrlXYZ = 'http://test-be.r2omm.xyz';
  static const serverUrl = String.fromEnvironment(
    'SERVER_URL',
    defaultValue: 'http://test-be.r2omm.xyz',
  );

  static const imageUrl = String.fromEnvironment(
    'IMAGE_URL',
    defaultValue: 'https://test.r2omm.info',
  );

  static const baseUrl = '$serverUrl/api';
  static final authenticationAPI = '$serverUrl/api/system/user/login';

  static const clientId = String.fromEnvironment(
    'CLIENT_ID',
    defaultValue: '2',
  );
  static const clientSecret = String.fromEnvironment(
    'CLIENT_SECRET',
    defaultValue: 'o5r3ahrCgCvHf23dcxl3s0XbnqIQe8dEZFo2mpRY',
  );

  static const String logLevel =
      String.fromEnvironment('LOG_LEVEL', defaultValue: 'info');

  static const bool isProd =
      const bool.fromEnvironment("IS_PROD", defaultValue: false);
}
