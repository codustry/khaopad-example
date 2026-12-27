Switch the Shop plugin on (Admin → Settings → Features → Shop), the
`enabledPlugins` site setting. Khao Pad 5.1 serves the storefront shop only
while it is on; 4.x and 5.0 storefronts ignore it, so switching it on first
changes nothing for visitors.

Settings are one row per key. apply.sql touches only the `enabledPlugins` row:
it creates `["shop"]` if the row is missing, or appends `"shop"` to the stored
JSON array, keeping every existing entry. It changes nothing if `"shop"` is
already there or the stored value is not a JSON array.

check.sql prints that row in full, and only the length of every other
setting (this repository's Actions logs are public), plus the migration state.
