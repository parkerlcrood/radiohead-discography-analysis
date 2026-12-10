-- Check for duplicate event identifiers
SELECT event_id, COUNT(*) AS occurrence_count
FROM dbo.MusicalEvents
GROUP BY event_id
HAVING COUNT(*) > 1;


-- Check for missing event identifiers
SELECT *
FROM dbo.MusicalEvents
WHERE event_id IS NULL;


-- Inspect event classification distribution
SELECT event_classification, COUNT(*) AS event_count
FROM dbo.MusicalEvents
GROUP BY event_classification
ORDER BY event_count DESC;


-- Reconcile analytical view counts
SELECT 'Modal Interchange' AS category, COUNT(*) AS event_count
FROM dbo.vw_ModalInterchange

UNION ALL

SELECT 'Metric Transitions', COUNT(*)
FROM dbo.vw_TimeChanges

UNION ALL

SELECT 'Chromatic Harmony', COUNT(*)
FROM dbo.vw_ChromaticHarmony;


-- Check for invalid timestamps
SELECT *
FROM dbo.MusicalEvents
WHERE timestamp_seconds < 0 OR timestamp_seconds IS NULL;