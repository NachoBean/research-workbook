# All-Methods Visual Aid

## Core Message

Descriptive statistics, MFDFA, and RQA answer different questions about the same behavioral time series.

## Unified Pipeline

```mermaid
flowchart TB
    A["Observed behavior during task"] --> B["Descriptive statistics"]
    A --> C["MFDFA"]
    A --> D["RQA"]

    B --> E["Amount, spread, distribution"]
    C --> F["Scale-dependent fluctuation structure"]
    D --> G["State recurrence and stability"]

    E --> H["What happened overall?"]
    F --> I["How was variability organized across time scales?"]
    G --> J["How did the system revisit or stabilize states?"]

    H --> K["Integrated perception-action interpretation"]
    I --> K
    J --> K
```

## Method Roles

```mermaid
flowchart LR
    A["Behavioral time series"] --> B["Amount Layer"]
    A --> C["Scale Layer"]
    A --> D["State Layer"]

    B --> E["Descriptives"]
    C --> F["MFDFA"]
    D --> G["RQA"]

    E --> H["Mean / median / SD / IQR"]
    F --> I["h(q) / tau(q) / f(alpha)"]
    G --> J["RR / DET / LAM / entropy"]
```

## Perception-Action Interpretation

```mermaid
flowchart TB
    A["Task constraints"] --> B["Perceptual information"]
    B --> C["Eye / body movement"]
    C --> B
    C --> D["Action organization"]
    D --> E["Response"]
    E --> A

    C --> F["Observed movement or gaze series"]
    E --> G["Observed response-time series"]

    F --> H["Descriptives"]
    F --> I["MFDFA"]
    F --> J["RQA"]
    G --> H
    G --> I
    G --> J
```

## Same Amount, Different Organization

```mermaid
flowchart LR
    A["Two signals with similar mean and SD"] --> B["Signal A"]
    A --> C["Signal B"]

    B --> D["Narrow spectrum"]
    B --> E["High recurrence"]
    C --> F["Broad spectrum"]
    C --> G["Low recurrence"]

    D --> H["Different temporal organization"]
    E --> H
    F --> H
    G --> H
```

## Teaching Sentence

> The methods are complementary because behavior can be similar in amount but different in temporal scaling or recurrence structure.

