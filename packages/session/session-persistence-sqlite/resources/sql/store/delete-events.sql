-- Used only for an unreferenced Segment while its append-only guard is transactionally lifted.
DELETE FROM events WHERE segment_id = ?;
