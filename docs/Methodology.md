# Methodology

Radiohead — An Exploratory Data Analysis of Rhythmic and Harmonic Vocabulary Over Time

## 1. Research objective and scope

This project explores how Radiohead's rhythmic and harmonic vocabulary varies across its nine studio albums. The objective is to identify patterns in tonal centers, modes, modal borrowing, meter transitions and chromatic techniques, and to allow individual observations to be examined in their compositional context. It is exploratory rather than a test of a predetermined hypothesis or an attempt to rank musical complexity.

The dataset covers 100 songs across nine studio albums released from 1993 to 2016, a 23-year release span. The unit of analysis is either a composition or an annotated musical event, depending on the visualization.

## 2. Data collection and annotation

The dataset was constructed through manual listening and music-theoretical analysis. Album and song metadata were recorded alongside primary tonal centers, modes, meters, tempo and duration. Individual observations were recorded in the Musical Events worksheet with a song identifier, elapsed timestamp, broad event type, specific classification, relevant musical states, confidence rating and explanatory notes.

Interpretations consider the surrounding harmonic and rhythmic context. Notes retain the reasoning behind individual observations and may refer to preceding passages in the same composition. The annotations are analytical judgments rather than automatically extracted audio features.

## 3. Event definitions

| Event                | Operational definition                                                                                                                                                                      |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Modal interchange    | Borrowing a chord from a parallel mode or scale while retaining the established tonal center.                                                                                               |
| Metric transition    | A change between established time signatures, including a return to the primary meter.                                                                                                      |
| Key change           | A shift in established tonal center, potentially accompanied by a mode change, supported by surrounding harmonic context.                                                                   |
| Chromatic mediant    | A chromatic relationship between chords whose roots are separated by a major or minor third and which share the same major or minor quality, under the classification convention used here. |
| Tritone substitution | Substitution of a dominant seventh chord with another dominant seventh chord whose root lies a tritone away, typically preserving dominant function.                                        |
| Secondary dominant   | A dominant-function chord temporarily tonicizing a scale degree other than the established tonic.                                                                                           |
| Chromatic anchor     | A dataset-specific label for a chord whose root lies a semitone from the resolution chord while sharing the same third.                                                                     |

Other recorded observations include odd meter, simultaneous meters, polyrhythm, scale change and tempo change. The broad source label MODULATION includes several harmonic techniques that do not necessarily constitute modulation in the strict theoretical sense. See [Data Dictionary](Data_Dictionary.md) for the complete classification vocabulary.

## 4. Event counting conventions

Repeated instances of the same modal borrowing relationship within a composition are consolidated into one analytical event. This captures the variety of relationships used rather than the total number of borrowed chord occurrences.

Recurring metric transitions that form part of an established structural pattern are consolidated rather than recorded at every recurrence. Non-repeating transitions are recorded individually. Both entry into a different meter and return to the original meter may be recorded as transitions.

Consequently, event counts reflect the adopted annotation conventions and are not exhaustive counts of chord changes or time-signature changes. Modal and metric event counts also represent different kinds of musical activity and should not be treated as interchangeable measures of complexity.

## 5. Analytical confidence

Confidence ratings (HIGH, MEDIUM and LOW) represent the analyst's subjective certainty in an interpretation. Ratings are informed by harmonic and rhythmic context, clarity of the tonal center and the existence of alternative interpretations. They are not statistical probabilities or independently calibrated scores. Notes provide additional context where a classification is ambiguous.

## 6. Data processing and architecture

```mermaid
flowchart TD
    A[Manual listening and analysis] --> B[Excel source workbook]
    B --> C[Flat-file exports and SSMS import]
    C --> D[SQL Server source tables]
    D --> E[SQL cleaning, views and queries]
    E --> F[Analytical datasets]
    F --> G[Power BI semantic model]
    G --> H[Interactive report]
```

Source tables were created using the SSMS Import Flat File wizard. The schema was subsequently exported for documentation and reproducibility. SQL cleaning addressed meter values incorrectly interpreted as dates and excluded rows without event identifiers from the event dataset. The original workbook retains supplementary notes.

The analytical SQL layer separates modal interchange, metric transitions and chromatic harmony. The modal interchange view additionally extracts origin and destination modes from underscore-delimited state labels. The Power BI semantic model associates event records with songs and albums and supports aggregation and interactive exploration.

The workbook stores durations in a time-of-day representation in which the hour and minute components encode track minutes and seconds. These components must be interpreted accordingly when calculating elapsed duration.

Primary key enforcement for the MusicalEvents table was deferred until after data cleaning because the original source contained supplementary analytical notes and blank rows without event identifiers. Following the removal of these records and validation of identifier uniqueness, a primary key constraint was established on the event_id column.

## 7. Data validation

During report development, aggregate event counts were reconciled against category-specific matrices and visualizations. Two metric transitions incorrectly classified as modal interchange were identified, corrected in the source dataset, and propagated through a semantic-model refresh, as documented on the report's Methodology page.

A separate inspection of the supplied final workbook found 254 identified events, no duplicate event identifiers and no event-to-song orphan references. Applying the supplied SQL view predicates to those records reproduces the report totals:

| Category           | Events |
| ------------------ | -----: |
| Modal interchange  |    115 |
| Metric transitions |     80 |
| Chromatic harmony  |     19 |
| Other              |     40 |
| Total              |    254 |

These checks establish consistency of the supplied records and aggregate categories, not independent verification of every musical interpretation. The SQL scripts were not executed against a live SQL Server instance during this documentation review.

## 8. Analytical presentation

The report contains six pages: Overview, Harmony, Rhythm, Chromatic Harmony, Song Explorer and Methodology. Album-level comparisons include total events and events per song, allowing the viewer to account for differences in album track counts. Matrices summarize tonal centers, modal borrowing relationships, primary meters and meter transitions. Chromatic chord relationships are summarized only where a Roman numeral relationship was recorded.

The Song Explorer groups compositions by their modal and metric event frequencies and supports inspection of individual songs through an elapsed-time event timeline, classifications, confidence ratings and notes.

## 9. Limitations

Manual listening and theoretical classification introduce analyst subjectivity, pattern-recognition limitations and theoretical ambiguity. The adopted counting conventions do not capture every recurrence of a musical relationship. A lack of recorded events does not imply a lack of musical sophistication.

Arrangement, rhythmic layering, voice leading, timbre, production and compositional structure are not comprehensively represented. Primary song-level tonal centers, meters and tempo values simplify music that may change over time. The analysis is limited to the selected studio-album corpus and should not be generalized to all Radiohead recordings or other artists without further evidence.

## Sources

This document expands the Methodology page (page 6) of `Radiohead_Report.pdf` using `Radiohead.xlsx`, `00_create_tables.sql`, `02_create_views.sql`, and the documented flat-file import and cleaning workflow. See [Data Dictionary](Data_Dictionary.md) for implementation details.
