# RQA Visual Aid

## Core Message

RQA asks whether a behavioral system returns to similar states, repeats sequences, or lingers in stable patterns over time.

## Conceptual Pipeline

```mermaid
flowchart LR
    A["Behavioral time series"] --> B["Reconstruct state space"]
    B --> C["Compare each state to every other state"]
    C --> D["Mark similar states as recurrent"]
    D --> E["Create recurrence plot"]
    E --> F["Quantify recurrence structures"]
    F --> G["Interpret state stability, repetition, transitions"]
```

## State-Space Reconstruction

```mermaid
flowchart TB
    A["Observed signal x(t)"] --> B["Choose delay tau"]
    A --> C["Choose embedding dimension m"]
    B --> D["State vector X(t)"]
    C --> D
    D --> E["Trajectory through reconstructed state space"]
```

## Recurrence Plot Structures

```mermaid
flowchart TB
    A["Recurrence plot"] --> B["Points"]
    A --> C["Diagonal lines"]
    A --> D["Vertical lines"]
    A --> E["Blocks"]
    A --> F["White bands"]

    B --> G["Returns to similar states"]
    C --> H["Repeated sequences"]
    D --> I["Lingering / trapping"]
    E --> J["Regime-like periods"]
    F --> K["Transitions / disruption"]
```

## Measure Family

```mermaid
flowchart TB
    A["RQA measures"] --> B["Recurrence rate"]
    A --> C["Determinism"]
    A --> D["Laminarity"]
    A --> E["Trapping time"]
    A --> F["Entropy"]

    B --> G["How often states recur?"]
    C --> H["How often sequences repeat?"]
    D --> I["How often states linger?"]
    E --> J["How long states linger?"]
    F --> K["How diverse are repeated sequences?"]
```

## Teaching Sentence

> RQA treats behavior as a trajectory through state space and asks when that trajectory returns to similar states.

