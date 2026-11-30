-- Members of the deleted head that no remaining Session covers, with their optional archive file.
SELECT p.member_id AS segment_id, c.archive
FROM segment_paths p
LEFT JOIN cold_segments c ON c.segment_id = p.member_id
WHERE p.segment_id = ?
  AND NOT EXISTS (
    SELECT 1 FROM sessions s JOIN segment_paths live ON live.segment_id = s.head_segment_id
    WHERE live.member_id = p.member_id
  );
