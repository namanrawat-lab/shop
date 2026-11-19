<?php
// Settings for every environment. Secrets never go in this file: they come
// from environment variables that the pipeline fills from Azure Key Vault.
$databases['default']['default'] = [
  'driver' => 'mysql',
  'host' => getenv('DB_HOST'),
  'database' => getenv('DB_NAME'),
  'username' => getenv('DB_USER'),
  'password' => getenv('DB_PASSWORD'),
];
$settings['hash_salt'] = getenv('DRUPAL_HASH_SALT');
$settings['config_sync_directory'] = '../config/sync';
$settings['trusted_host_patterns'] = ['^shop\.example\.com$'];
if (file_exists(__DIR__ . '/settings.local.php')) {
  include __DIR__ . '/settings.local.php';
}

$settings['redis.connection']['host'] = getenv('REDIS_HOST');
$settings['cache']['default'] = 'cache.backend.redis';
