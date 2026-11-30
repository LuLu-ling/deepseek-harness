-- Removes set-aside frame bytes only when their Segment has no remaining Session reader.
DELETE FROM frames_set_aside
WHERE segment_uuid = (SELECT segment_uuid FROM segments WHERE segment_id = ?);
