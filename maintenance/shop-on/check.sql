SELECT key, value, updated_at FROM site_settings WHERE key = 'enabledPlugins';
SELECT key, length(value) AS value_length, updated_at FROM site_settings ORDER BY key;
SELECT name, applied_at FROM d1_migrations ORDER BY id DESC LIMIT 5;
SELECT count(*) AS migrations FROM d1_migrations;
