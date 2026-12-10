-- Modal Interchange View
CREATE OR ALTER VIEW dbo.vw_ModalInterchange AS
SELECT event_id, song_id, timestamp_seconds, event_type, previous_state, new_state,
    
    SUBSTRING(previous_state, CHARINDEX('_', previous_state) + 1, LEN(previous_state)) AS origin_mode,
    SUBSTRING(new_state, CHARINDEX('_', new_state) + 1, LEN(new_state)) AS destination_mode,

    confidence,
    notes

FROM MusicalEvents
WHERE event_classification = 'MODAL_INTERCHANGE';
GO

-- Meter Transition View
CREATE OR ALTER VIEW dbo.vw_TimeChanges AS
SELECT *
FROM dbo.MusicalEvents
WHERE event_type != 'MODULATION' AND event_classification = 'METER_TRANSITION';
GO

-- Chromatic Harmony View
CREATE OR ALTER VIEW dbo.vw_ChromaticHarmony AS
SELECT *
FROM dbo.MusicalEvents
WHERE event_type = 'MODULATION' AND event_classification NOT IN (
      'MODAL_INTERCHANGE',
      'KEY_CHANGE'
);
GO