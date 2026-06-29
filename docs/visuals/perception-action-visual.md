# Perception-Action Visual Aid

## Core Message

Behavior during a task is not only an output. It is part of an ongoing loop in which perception and action continuously shape one another.

## Conceptual Loop

```mermaid
flowchart LR
    A["Task constraints"] --> B["Available information"]
    B --> C["Perceptual sampling"]
    C --> D["Body / eye movement"]
    D --> C
    D --> E["Action organization"]
    E --> F["Response"]
    F --> A

    A --> G["Task demands, rules, timing, environment"]
    B --> H["What can be seen, felt, heard, or acted on"]
    C --> I["Attention, gaze, exploration, information pickup"]
    D --> J["Posture, gaze shifts, hand/body movement"]
    E --> K["Coordination, preparation, adjustment"]
    F --> L["RT, choice, accuracy, overt action"]
```

## Observable Data Streams

```mermaid
flowchart TB
    A["Perception-action process"] --> B["Response-time series"]
    A --> C["Eye-movement series"]
    A --> D["Body-movement series"]

    B --> E["Response production"]
    C --> F["Perceptual sampling"]
    D --> G["Embodied regulation"]

    E --> H["Descriptives / MFDFA / RQA"]
    F --> H
    G --> H
```

## Analysis Layers

```mermaid
flowchart TB
    A["Observed behavioral signal"] --> B["Descriptive statistics"]
    A --> C["MFDFA"]
    A --> D["RQA"]

    B --> E["Amount and distribution"]
    C --> F["Scale-dependent fluctuations"]
    D --> G["Recurrent states"]

    E --> H["Perception-action interpretation"]
    F --> H
    G --> H
```

## Full Teaching Map

```mermaid
flowchart TB
    A["Task constraints"] --> B["Information available to participant"]
    B --> C["Perceptual sampling"]
    C --> D["Movement and action regulation"]
    D --> C
    D --> E["Response production"]
    E --> A

    C --> F["Eye movement data"]
    D --> G["Body movement data"]
    E --> H["Response time data"]

    F --> I["Descriptives"]
    F --> J["MFDFA"]
    F --> K["RQA"]

    G --> I
    G --> J
    G --> K

    H --> I
    H --> J
    H --> K

    I --> L["What happened overall?"]
    J --> M["How were fluctuations organized across time scales?"]
    K --> N["How did the system revisit or stabilize states?"]

    L --> O["Integrated interpretation"]
    M --> O
    N --> O
```

## One-Sentence Version

> The task shapes what information is available, movement shapes what information is sampled, and the resulting behavior can be analyzed as response production, perceptual sampling, and embodied regulation unfolding through time.

