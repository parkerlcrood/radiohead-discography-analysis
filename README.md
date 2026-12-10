# Radiohead: An Exploratory Analysis of Harmonic and Rhythmic Vocabulary

## Project Overview

An end-to-end exploratory data analysis of Radiohead's musical evolution across their nine studio albums, released between 1993 and 2016.

This project investigates patterns in harmonic and rhythmic vocabulary through an original dataset constructed from manual listening and music-theoretical analysis of 100 compositions. Musical observations were systematically recorded, classified, cleaned, and transformed using Microsoft Excel and SQL Server before being incorporated into an interactive Power BI report.

The project demonstrates original data collection, relational database design, data cleaning, SQL transformations, semantic modeling, exploratory data analysis, and interactive data visualization.

## Project Scope

| Metric                   |     Value |
| ------------------------ | --------: |
| Studio Albums            |         9 |
| Songs Analyzed           |       100 |
| Release Span             | 1993–2016 |
| Recorded Musical Events  |       254 |
| Modal Interchange Events |       115 |
| Metric Transitions       |        80 |
| Chromatic Harmony Events |        19 |
| Other Musical Events     |        41 |
| Interactive Report Pages |         6 |

## Dashboard Preview

![Overview Dashboard](images/01_Overview.jpg)

**[View the complete Power BI report (PDF)](reports/Radiohead_Report.pdf)**

## Research Objectives

The analysis was conducted as an exploratory investigation rather than an attempt to validate a predetermined hypothesis.

The primary research objectives were to:

- Investigate changes in harmonic and rhythmic vocabulary throughout Radiohead's discography.
- Identify recurring modal borrowing relationships and chromatic harmonic techniques.
- Examine the distribution of primary tonal centers, modes, and time signatures.
- Identify compositions and albums responsible for concentrations of recorded musical activity.
- Provide an interactive environment for exploring individual compositions and their underlying musical annotations.

## Key Findings

| Finding                                     | Result                                                                                                      |
| ------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| Most prevalent modal borrowing relationship | Ionian borrowing from the parallel Aeolian mode accounts for approximately 18% of modal interchange events. |
| Concentration of metric activity            | _Hail to the Thief_ accounts for 40% of recorded metric transitions.                                        |
| Song-level concentration                    | _Sail to the Moon_ and _Paranoid Android_ account for approximately 48% of metric transitions.              |
| Distribution of metric activity             | 81% of compositions contain no recorded metric transitions.                                                 |
| Modal activity                              | _OK Computer_ contains the highest number of recorded modal interchange events, with 20.                    |
| Chromatic harmony                           | Chromatic mediants and secondary dominants account for 15 of the 19 recorded chromatic harmony events.      |

The results reveal that recorded metric activity is concentrated within a relatively small subset of compositions, while modal interchange is distributed more broadly throughout the discography.

These findings describe recorded musical activity under the adopted annotation methodology rather than providing an objective ranking of compositional complexity.

## Technical Stack

| Technology                   | Application                                                                       |
| ---------------------------- | --------------------------------------------------------------------------------- |
| Microsoft Excel              | Original data collection, structured annotation, and flat-file preparation        |
| SQL Server                   | Relational data storage, data cleaning, and analytical transformations            |
| T-SQL                        | Data manipulation, view creation, string parsing, and validation                  |
| SQL Server Management Studio | Database administration and flat-file ingestion                                   |
| Power Query                  | Data preparation, formatting, and analytical feature construction                 |
| DAX                          | Calculated columns, measures, dynamic aggregations, and filter-context management |
| Power BI                     | Semantic modeling, interactive visualization, and exploratory reporting           |
| Git / GitHub                 | Version control and project documentation                                         |

## Data Pipeline Architecture

```mermaid
flowchart TD
    A[Manual Listening and Music-Theoretical Analysis]
    B[Structured Excel Dataset]
    C[CSV Flat-File Preparation]
    D[SQL Server Database]
    E[Data Cleaning and Integrity Enforcement]
    F[SQL Analytical Views and Queries]
    G[Derived Analytical Datasets]
    H[Power BI Semantic Model]
    I[Interactive Analytical Report]

    A --> B --> C --> D --> E --> F --> G --> H --> I
```

### 1. Original Data Collection

All 100 compositions were individually examined through manual listening and music-theoretical analysis.

The resulting dataset records:

- Album and composition metadata.
- Primary tonal centers and modes.
- Primary time signatures.
- Timestamped musical events.
- Harmonic and rhythmic classifications.
- Previous and resulting musical states.
- Qualitative analytical confidence ratings.
- Contextual notes explaining theoretical interpretations.

Unlike analyses based on existing music metadata APIs, the musical event dataset was constructed specifically for this project.

### 2. Data Ingestion and Cleaning

Structured data was exported from Excel into CSV files and imported into SQL Server using the SSMS Import Flat File wizard.

Data cleaning operations included:

- Correcting time signatures incorrectly interpreted as dates during spreadsheet data entry.
- Removing records without valid event identifiers.
- Separating supplementary analytical notes from classified event records.
- Validating event identifier uniqueness.
- Preparing standardized records for category-specific analysis.

The initial database schema permitted nullable event identifiers to accommodate the original source data. Primary key enforcement for musical events was deferred until after the removal of records without identifiers.

### 3. SQL Transformation Layer

SQL views and queries were developed to extract category-specific analytical datasets from the central musical events table.

| Analytical View       | Purpose                                                                                                  |
| --------------------- | -------------------------------------------------------------------------------------------------------- |
| `vw_ModalInterchange` | Isolates modal interchange events and extracts origin and destination modes from encoded musical states. |
| `vw_TimeChanges`      | Isolates recorded transitions between established time signatures.                                       |
| `vw_ChromaticHarmony` | Isolates chromatic harmonic techniques outside modal interchange and key changes.                        |

The transformation layer separates the original analytical records from their category-specific representations while preserving event identifiers, timestamps, confidence ratings, and contextual annotations.

### 4. Semantic Modeling and Visualization

The analytical datasets were incorporated into Power BI through a relational semantic model.

Power Query and DAX were used to construct analytical features, measures, and interactive reporting functionality, including:

- Distinct musical event counts.
- Event frequencies at the composition and album levels.
- Normalized events-per-song measures.
- Dynamic switching between total and normalized event counts.
- Modal borrowing and meter transition matrices.
- Song-level musical activity distributions.
- Dynamic song and event selection.
- Timestamp-based musical event timelines.
- Context-sensitive analytical annotations.

## Database Architecture

![Database Schema](docs/Database_Schema.png)

The relational database is organized around three primary entities:

| Table         | Granularity                           | Purpose                                                       |
| ------------- | ------------------------------------- | ------------------------------------------------------------- |
| Albums        | One record per album                  | Stores album metadata.                                        |
| Songs         | One record per composition            | Stores song metadata and primary musical characteristics.     |
| MusicalEvents | One record per classified observation | Stores timestamped musical events and analytical annotations. |

The database supports one-to-many logical relationships between albums and compositions, and between compositions and musical events.

Category-specific SQL views provide analytical subsets of the central event dataset.

See the [Data Dictionary](docs/Data_Dictionary.md) for detailed column definitions, data types, classifications, and null-value conventions.

## Power BI Semantic Model

![Power BI Semantic Model](docs/PowerBI_Model.png)

The semantic model connects album and composition metadata to the complete musical event dataset and its category-specific analytical tables.

This architecture supports filtering and aggregation across albums, individual compositions, musical classifications, and recorded events.

## Report Pages

### 1. Overview

![Overview](images/01_Overview.jpg)

Provides a discography-wide summary of musical activity, including headline metrics, historical trends, event-type distributions, and major analytical findings.

An interactive display control allows users to switch between total event counts and normalized events per song.

### 2. Harmony

![Harmony](images/02_Harmony.jpg)

Examines the distribution of tonal centers, primary modes, and modal borrowing relationships.

The modal borrowing matrix provides a structured representation of relationships between established modes and the parallel modes or scales from which chords are borrowed.

### 3. Rhythm

![Rhythm](images/03_Rhythm.jpg)

Investigates primary time signatures, meter transition patterns, and the distribution of metric activity across albums and compositions.

The transition matrix distinguishes the previous meter from the resulting meter, allowing recurring transition relationships to be identified.

### 4. Chromatic Harmony

![Chromatic Harmony](images/04_Chromatic_Harmony.jpg)

Examines chromatic harmonic techniques, including:

- Chromatic mediants.
- Secondary dominants.
- Tritone substitutions.
- Chromatic anchors, as defined within the project methodology.

The page includes technique distributions, applicable Roman numeral relationships, and album-level comparisons.

### 5. Song Explorer

![Song Explorer](images/05_Song_Explorer.jpg)

Provides an interactive environment for investigating individual compositions.

Users can explore the distribution of songs by modal and metric event frequency, select individual compositions, and examine timestamped musical events.

Selecting an event reveals its classification, musical state or relationship, analytical confidence, and contextual notes.

### 6. Methodology

![Methodology](images/06_Methodology.jpg)

Documents the research objective, analytical scope, data architecture, event definitions, counting conventions, validation procedures, confidence ratings, and limitations.

## Research Methodology

Musical events were identified through manual listening and contextual music-theoretical interpretation.

Repeated instances of the same modal borrowing relationship within a composition were consolidated into a single analytical event. Recurring metric transitions forming part of an established structural pattern were similarly consolidated, while non-repeating metric transitions were recorded individually.

This approach emphasizes the variety and distribution of musical relationships rather than their absolute recurrence frequency.

Each event was assigned a qualitative confidence rating reflecting the analyst's certainty in its interpretation. Contextual notes preserve theoretical reasoning and alternative interpretations where applicable.

The complete methodology is available in [Methodology.md](docs/Methodology.md).

## Data Validation

Data validation was performed at both the source-data and analytical-reporting levels.

Validation procedures included:

- Checking event identifiers for missing and duplicate values.
- Checking event records against composition identifiers.
- Inspecting event classification distributions.
- Reconciling category-specific analytical counts against the complete event dataset.
- Comparing SQL-derived datasets with Power BI aggregations.
- Investigating inconsistencies in musical event classifications.

During report validation, two metric transitions were identified as incorrectly classified modal interchange events. The source records were corrected and the Power BI semantic model was refreshed.

This iterative validation process helped maintain consistency between individual musical annotations, analytical datasets, and report-level findings.

## Repository Structure

```text
Radiohead/
├── data/
│   └── Original Excel workbook and derived CSV datasets
│
├── docs/
│   ├── Data_Dictionary.md
│   ├── Methodology.md
│   ├── Database_Schema.png
│   └── PowerBI_Model.png
│
├── images/
│   ├── 01_Overview.png
│   ├── 02_Harmony.png
│   ├── 03_Rhythm.png
│   ├── 04_Chromatic_Harmony.png
│   ├── 05_Song_Explorer.png
│   └── 06_Methodology.png
│
├── powerbi/
│   └── Radiohead.pbix
│
├── reports/
│   └── Radiohead_Report.pdf
│
├── sql/
│   ├── 00_create_tables.sql
│   ├── 01_data_cleaning.sql
│   ├── 02_create_views.sql
│   ├── 03_analytical_queries.sql
│   └── 04_data_validation.sql
│
├── .gitignore
└── README.md
```

## Reproducing the Analysis

### Exploring the Existing Report

The simplest way to explore the project is to open the exported PDF report or download the PBIX file and open it using Power BI Desktop.

The PDF provides a static representation of all six report pages, while the PBIX file provides access to the interactive report and semantic model.

### Reconstructing the SQL Transformation Layer

1. Download or clone the repository.
2. Create a project database in SQL Server.
3. Review `00_create_tables.sql` for the original database schema.
4. Import the source CSV datasets into the corresponding tables using the SSMS Import Flat File wizard, or load the datasets into tables created from the supplied schema.
5. Execute `01_data_cleaning.sql`.
6. Execute `02_create_views.sql`.
7. Execute `03_analytical_queries.sql` to inspect and extract the analytical datasets.
8. Execute `04_data_validation.sql` to verify data integrity and reconcile analytical counts.

The original schema script was generated from the database created during flat-file ingestion to document the initial table structure.

### Refreshing the Power BI Report

Open the PBIX file in Power BI Desktop and update the data source paths through Power Query or Data Source Settings to reference the appropriate local datasets.

Refresh the semantic model after updating the source paths.

## Limitations

The dataset was constructed through manual listening and music-theoretical analysis. Consequently, event identification and classification are subject to analyst interpretation, pattern recognition, and theoretical ambiguity.

Additional limitations include:

- Event frequencies reflect the adopted counting conventions rather than an exhaustive count of musical changes.
- Qualitative confidence ratings represent subjective analytical certainty rather than statistical probabilities.
- Musical characteristics such as arrangement, timbre, production, voice leading, and rhythmic layering are not comprehensively represented.
- Primary tonal centers and modes may simplify compositions containing substantial tonal ambiguity.
- Events-per-song normalization accounts for differences in album track counts but does not account for differences in composition duration.

The analysis should therefore be interpreted as an exploratory representation of selected musical characteristics rather than an objective measurement of musical complexity.

## Conclusion

This project demonstrates how qualitative, domain-specific observations can be transformed into structured analytical data through systematic collection, relational modeling, SQL transformations, and interactive business intelligence tools.

By combining music-theoretical analysis with data analytics, the project provides a reproducible framework for investigating patterns in musical composition at both the discography and individual-song levels.

## Author

**Parker Reed**

B.S. Technology and Information Management  
University of California, Santa Cruz

[GitHub Profile](https://github.com/parkerlcrood)
