-- Fix the first value column
UPDATE dbo.MusicalEvents
SET previous_state = CONCAT(
    MONTH(TRY_CAST(CONCAT(previous_state, '-2000') AS DATE)), 
    '/', 
    DAY(TRY_CAST(CONCAT(previous_state, '-2000') AS DATE))
)
WHERE event_type IN ('METER_CHANGE', 'POLYMETER', 'ODD_TIME')
  AND previous_state LIKE '%-%'
  AND TRY_CAST(CONCAT(previous_state, '-2000') AS DATE) IS NOT NULL;

-- Fix the second value column
UPDATE dbo.MusicalEvents
SET new_state = CONCAT(
    MONTH(TRY_CAST(CONCAT(new_state, '-2000') AS DATE)), 
    '/', 
    DAY(TRY_CAST(CONCAT(new_state, '-2000') AS DATE))
)
WHERE event_type IN ('METER_CHANGE', 'POLYMETER', 'ODD_TIME')
  AND new_state LIKE '%-%'
  AND TRY_CAST(CONCAT(new_state, '-2000') AS DATE) IS NOT NULL;

-- Remove records without event identifiers
DELETE FROM MusicalEvents WHERE event_id IS NULL;

--Inspect cleaned dataset
SELECT * FROM MusicalEvents;

-- Enforce event identifier integrity after cleaning.
-- The initial flat-file import permits null identifiers.

ALTER TABLE dbo.MusicalEvents
ALTER COLUMN event_id NVARCHAR(50) NOT NULL;

ALTER TABLE dbo.MusicalEvents
ADD CONSTRAINT PK_MusicalEvents
PRIMARY KEY (event_id);