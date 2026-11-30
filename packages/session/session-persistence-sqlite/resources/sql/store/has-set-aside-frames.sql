-- Detects the optional table retained when a version 1 upgrade finds unreadable frames.
SELECT name FROM sqlite_schema WHERE type = 'table' AND name = 'frames_set_aside';
