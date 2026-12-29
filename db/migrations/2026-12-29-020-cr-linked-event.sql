-- Migration 2026-12-29-020: link a change request to an activity of the Sequence of Events
-- Runs once, inside a transaction (if any statement fails, none of it is applied).
--
-- A change request can name the one activity (event) it affects. event_id points at the event; the project's events are deleted
-- and re-created on every project save, so the server re-points event_id after each save (matching the event the form already
-- carries). event_label keeps "<seq>. <event name>" as it was when linked / last re-pointed, so the link still reads sensibly
-- if the activity is later removed from the Sequence of Events (event_id then becomes NULL).
-- Optional. Existing change requests keep it empty.

ALTER TABLE change_requests ADD COLUMN IF NOT EXISTS event_id INTEGER REFERENCES project_events(id) ON DELETE SET NULL;
ALTER TABLE change_requests ADD COLUMN IF NOT EXISTS event_label TEXT;
CREATE INDEX IF NOT EXISTS idx_change_requests_event ON change_requests(event_id);
