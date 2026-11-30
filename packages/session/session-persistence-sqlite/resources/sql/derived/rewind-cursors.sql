-- Keeps pending rebuild cursors below rowids that SQLite may reuse after tail deletion.
UPDATE derivations SET cursor = (SELECT COALESCE(max(event_no), 0) FROM events)
WHERE cursor > (SELECT COALESCE(max(event_no), 0) FROM events);
