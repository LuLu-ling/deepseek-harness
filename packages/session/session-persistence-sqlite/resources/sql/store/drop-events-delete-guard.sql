-- Lift the append-only guard only inside a Session deletion transaction.
DROP TRIGGER events_no_delete;
