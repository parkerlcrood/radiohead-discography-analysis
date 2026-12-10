# Data Dictionary

Radiohead — An Exploratory Data Analysis of Rhythmic and Harmonic Vocabulary

## 1. Database overview

The SQL Server database `RadioheadAnalysis` contains three source tables imported from flat files derived from `Radiohead.xlsx`. The workbook contains the sheets `Albums`, `Songs`, and `Musical Events`; the last corresponds to `dbo.MusicalEvents` in SQL Server.

| Object                    | Grain                                  | Records |
| ------------------------- | -------------------------------------- | ------: |
| `dbo.Albums`              | One studio album                       |       9 |
| `dbo.Songs`               | One composition                        |     100 |
| `dbo.MusicalEvents`       | One identified analytical event        |     254 |
| `dbo.vw_ModalInterchange` | One modal interchange event            |     115 |
| `dbo.vw_TimeChanges`      | One recorded meter transition          |      80 |
| `dbo.vw_ChromaticHarmony` | One classified chromatic harmony event |      19 |

Counts are calculated from the supplied workbook after excluding rows without event identifiers and applying the supplied view predicates. Views are subsets of MusicalEvents, not additional observations. The remaining 41 events fall outside these three views.

## 2. Source tables

Types, nullability and enforced keys below follow `00_create_tables.sql`. Logical references are identified separately from SQL constraints.

### Albums

| Column         | SQL type       | Nullable | Key | Description                  |
| -------------- | -------------- | -------- | --- | ---------------------------- |
| `album_id`     | `nvarchar(50)` | No       | PK  | Album identifier, e.g. `RH1` |
| `album_name`   | `nvarchar(50)` | No       | —   | Studio album title           |
| `release_year` | `smallint`     | No       | —   | Recorded release year        |
| `release_date` | `date`         | No       | —   | Recorded release date        |

### Songs

| Column          | SQL type        | Nullable | Key        | Description                                                                          |
| --------------- | --------------- | -------- | ---------- | ------------------------------------------------------------------------------------ |
| `song_id`       | `nvarchar(50)`  | No       | PK         | Song identifier, e.g. `SG1`                                                          |
| `album_id`      | `nvarchar(50)`  | No       | Logical FK | Associated album                                                                     |
| `track_number`  | `tinyint`       | No       | —          | Track position within album                                                          |
| `song_title`    | `nvarchar(100)` | No       | —          | Composition title                                                                    |
| `duration`      | `time(7)`       | No       | —          | Track length encoded as hours and minutes rather than minutes and seconds; see below |
| `tempo`         | `tinyint`       | No       | —          | Recorded tempo in beats per minute (BPM)                                             |
| `tonal_center`  | `nvarchar(50)`  | No       | —          | Primary tonal center, e.g. `E`, `Bb`                                                 |
| `primary_mode`  | `nvarchar(50)`  | No       | —          | Primary mode of the composition                                                      |
| `primary_meter` | `char(10)`      | Yes      | —          | Primary time signature or `Variable`                                                 |

**Duration convention:** A stored value of `03:29:00` represents 3 minutes and 29 seconds, not 3 hours and 29 minutes. Convert using the stored hour component × 60 plus the stored minute component. Tempo is a single recorded value and does not represent a complete tempo map.

### MusicalEvents

| Column                 | SQL type        | Nullable | Key                | Description                                             |
| ---------------------- | --------------- | -------- | ------------------ | ------------------------------------------------------- |
| `event_id`             | `nvarchar(50)`  | Yes      | Logical identifier | Unique event identifier, e.g. `EVT1`                    |
| `song_id`              | `nvarchar(50)`  | Yes      | Logical FK         | Associated song                                         |
| `timestamp_seconds`    | `smallint`      | Yes      | —                  | Elapsed seconds at the annotated event                  |
| `event_type`           | `nvarchar(50)`  | Yes      | —                  | Broad event category                                    |
| `previous_state`       | `nvarchar(50)`  | Yes      | —                  | Prior musical state, where applicable                   |
| `new_state`            | `nvarchar(50)`  | Yes      | —                  | Resulting state or chord relationship, where applicable |
| `event_classification` | `nvarchar(50)`  | Yes      | —                  | Specific analytical classification                      |
| `confidence`           | `nvarchar(50)`  | Yes      | —                  | Qualitative certainty of interpretation                 |
| `notes`                | `nvarchar(200)` | Yes      | —                  | Contextual observations and theoretical reasoning       |

### Relationships

- Albums.album_id → Songs.album_id: logical one-to-many relationship.
- Songs.song_id → MusicalEvents.song_id: logical one-to-many relationship.
- The exported schema enforces primary keys on Albums and Songs only. It contains no foreign-key constraints or MusicalEvents primary key.
- In the supplied workbook, the 254 identified events have unique event IDs and all reference existing songs.

## 3. Analytical views

### vw_ModalInterchange

Filter: `event_classification = 'MODAL_INTERCHANGE'`.

| Output column                                            | Source / derivation                                   |
| -------------------------------------------------------- | ----------------------------------------------------- |
| `event_id`, `song_id`, `timestamp_seconds`, `event_type` | Unchanged from MusicalEvents                          |
| `previous_state`, `new_state`                            | Unchanged from MusicalEvents                          |
| `origin_mode`                                            | Text following the first underscore in previous_state |
| `destination_mode`                                       | Text following the first underscore in new_state      |
| `confidence`, `notes`                                    | Unchanged from MusicalEvents                          |

The derived mode fields are SQL string expressions over `nvarchar(50)` inputs. For example, `E_AEOLIAN` → `E_MIXOLYDIAN` yields `AEOLIAN` and `MIXOLYDIAN`. The view does not include event_classification because it is fixed by the filter. The extraction assumes underscore-delimited state labels; it does not independently validate theoretical meaning.

### vw_TimeChanges

Filter: `event_type != 'MODULATION' AND event_classification = 'METER_TRANSITION'`.

All nine MusicalEvents columns are retained with their original types. Odd-meter observations and simultaneous-meter observations are not counted as meter transitions unless they meet this predicate.

### vw_ChromaticHarmony

Filter: `event_type = 'MODULATION' AND event_classification NOT IN ('MODAL_INTERCHANGE', 'KEY_CHANGE')`.

All nine MusicalEvents columns are retained. In the current dataset, the predicate selects chromatic anchors, chromatic mediants, secondary dominants and tritone substitutions. New classifications under MODULATION may also satisfy this predicate in future versions.

## 4. Categorical variables

### Event types and classifications

| event_type     | event_classification      | Count | Meaning                                                                                        |
| -------------- | ------------------------- | ----: | ---------------------------------------------------------------------------------------------- |
| `MODULATION`   | `MODAL_INTERCHANGE`       |   115 | Borrowing from a parallel mode or scale                                                        |
| `MODULATION`   | `KEY_CHANGE`              |    27 | Change in established tonal center, potentially with a mode change                             |
| `MODULATION`   | `SECONDARY_DOMINANT`      |     8 | Dominant-function chord tonicizing a non-tonic degree                                          |
| `MODULATION`   | `CHROMATIC_MEDIANT`       |     7 | Chromatic third-related chords of the same major or minor quality under the adopted convention |
| `MODULATION`   | `TRITONE_SUBSTITUTION`    |     2 | Dominant seventh substitution a tritone away                                                   |
| `MODULATION`   | `CHROMATIC_ANCHOR`        |     2 | Dataset-specific semitone root relationship with a shared third                                |
| `METER_CHANGE` | `METER_TRANSITION`        |    80 | Transition between established meters                                                          |
| `ODD_TIME`     | `ODD_METER`               |     7 | Observation of an odd meter without a transition                                               |
| `POLYMETER`    | `SIMULTANEOUS_METERS`     |     4 | Concurrent metric patterns                                                                     |
| `POLYRHYTHM`   | `MULTIPLE_RHYTHMS`        |     1 | Concurrent rhythmic patterns                                                                   |
| `SCALE_CHANGE` | `DIATONIC_TO_SYMMETRICAL` |     1 | Transition from a diatonic to a symmetrical scale                                              |
| `TEMPO_CHANGE` | `BPM_CHANGE`              |     1 | Change in recorded tempo                                                                       |

`MODULATION` is a broad dataset label and does not imply that every associated event changes the tonal center.

### Song-level categories

| Field           | Observed values                                         |
| --------------- | ------------------------------------------------------- |
| `tonal_center`  | C, C#, D, D#, E, F, F#, G, G#, A, Bb, B                 |
| `primary_mode`  | Ionian, Dorian, Phrygian, Lydian, Mixolydian, Aeolian   |
| `primary_meter` | 3/4, 4/4, 5/4, 6/8, 7/4, 7/8, 9/8, 10/4, 10/8, Variable |

## 5. State encoding and missing values

| Context              | Example              | Interpretation             |
| -------------------- | -------------------- | -------------------------- |
| Tonal or modal state | `E_AEOLIAN`          | Tonal center and mode      |
| Meter                | `6/8`                | Time signature             |
| Polymeter            | `4/4 + 5/8`          | Concurrent meters          |
| Chord relationship   | `III`, `iii`, `V/ii` | Roman numeral relationship |
| Tempo                | `79BPM`              | Tempo in beats per minute  |
| Polyrhythm           | `2:3`                | Rhythmic ratio             |

State columns are context-dependent, not uniformly before/after chord fields. Missing states can be intentional: chromatic anchors and tritone substitutions have no recorded state pair in this workbook; secondary dominants and chromatic mediants use new_state for the Roman numeral relationship. Odd-meter observations may only populate previous_state. Consult notes for context rather than imputing a missing state.

The workbook has 57 rows without event IDs, including 12 rows containing supplementary Present Tense notes. These are not event records and are excluded from event counts. Preserve the original workbook for those supplementary notes.

## 6. Report-level derived fields

The report groups events into Modal, Metric, Chromatic and Other categories using the analytical subsets above. Song-level modal and metric frequencies count associated events, including zero for songs without matching records. Album-level events per song divide category event counts by song counts. The timeline uses elapsed seconds and the event annotations. These are semantic-model concepts, not additional SQL source columns.

## Sources

- `Radiohead.xlsx`: source records and observed values.
- `00_create_tables.sql`: SQL types, nullability and constraints.
- `02_create_views.sql`: analytical view definitions.
- `Radiohead_Report.pdf`: report categories and methodology.
