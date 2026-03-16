-- Add allowed_menus column to staff for role-based sidebar menu access
-- Stores comma-separated menu keys (e.g. dashboard.php,temples_india,mantras)
ALTER TABLE `staff` ADD COLUMN `allowed_menus` TEXT NULL DEFAULT NULL AFTER `designation`;
