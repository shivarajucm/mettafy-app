"""Cold storage for deleted accounts.

When an account's 30-day deletion window ends, every row that belongs to it
(found by following foreign keys from `users`) is copied into one
compressed bundle in `cold_archives`, and the live rows are deleted. The
person can restore the account by signing in again with the same email and
password; staff can restore it, or erase the bundle for good when someone
exercises their right to erasure. `COLD_STORAGE_DAYS` (0 = no limit) erases
bundles older than that automatically."""
