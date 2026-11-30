-- Remove one logical Session without changing its immutable Segment ancestry.
DELETE FROM sessions WHERE session_id = ?;
