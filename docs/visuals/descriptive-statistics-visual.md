# Descriptive Statistics Visual Aid

## Core Message

Descriptive statistics summarize the amount, spread, and distribution of behavior. They are the first layer of analysis, but they usually collapse temporal order.

## Conceptual Flow

```mermaid
flowchart LR
    A["Observed behavioral data"] --> B["Data quality checks"]
    B --> C["Distribution shape"]
    B --> D["Center"]
    B --> E["Spread"]
    B --> F["Range and outliers"]

    C --> G["Histogram / density / boxplot"]
    D --> H["Mean / median"]
    E --> I["SD / variance / IQR"]
    F --> J["Min / max / exclusion review"]

    G --> K["What happened overall?"]
    H --> K
    I --> K
    J --> K
```

## What This Analysis Sees

```mermaid
flowchart TB
    A["Behavioral observations"] --> B["Amount"]
    A --> C["Spread"]
    A --> D["Distribution"]
    A --> E["Outliers"]

    B --> F["How much?"]
    C --> G["How variable overall?"]
    D --> H["What shape?"]
    E --> I["Any unusual values?"]
```

## What This Analysis Does Not See By Itself

```mermaid
flowchart TB
    A["Descriptive statistics"] --> B["Usually collapse time"]
    B --> C["Do not show scale-dependent fluctuation structure"]
    B --> D["Do not show recurrence of states"]
    B --> E["Do not show sequence dynamics"]

    C --> F["Use MFDFA"]
    D --> G["Use RQA"]
    E --> G
```

## Teaching Sentence

> Descriptive statistics tell us how much behavior occurred and how values were distributed, but they do not tell us how behavior unfolded through time.

