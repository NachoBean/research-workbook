# MFDFA Visual Aid

## Core Message

MFDFA asks whether small, typical, and large fluctuations in a behavioral time series scale the same way across time.

## Conceptual Pipeline

```mermaid
flowchart LR
    A["Behavioral time series"] --> B["Mean-center"]
    B --> C["Build cumulative profile"]
    C --> D["Divide into windows across scales"]
    D --> E["Fit local trend in each window"]
    E --> F["Compute residual fluctuation"]
    F --> G["Weight fluctuations by q"]
    G --> H["Estimate h(q)"]
    H --> I["Compute tau(q)"]
    I --> J["Compute alpha and f(alpha)"]
    J --> K["Interpret multifractal spectrum"]
```

## What q Does

```mermaid
flowchart TB
    A["q-moments"] --> B["Positive q"]
    A --> C["q near zero"]
    A --> D["Negative q"]

    B --> E["Large fluctuations"]
    C --> F["Typical fluctuation structure"]
    D --> G["Small fluctuations"]

    E --> H["Bursts / lapses / large corrections"]
    F --> I["Dominant scaling pattern"]
    G --> J["Micro-adjustments / subtle regulation"]
```

## Spectrum Anatomy

```mermaid
flowchart LR
    A["Left side of spectrum"] --> B["Large-fluctuation scaling"]
    C["Peak"] --> D["Typical scaling strength"]
    E["Right side of spectrum"] --> F["Small-fluctuation scaling"]

    G["Width"] --> H["Range of scaling strengths"]
    I["Asymmetry"] --> J["Different contribution of large vs small fluctuations"]
```

## Output Family

```mermaid
flowchart TB
    A["MFDFA outputs"] --> B["Fq(s)"]
    A --> C["h(q)"]
    A --> D["tau(q)"]
    A --> E["f(alpha)"]

    B --> F["Check scaling fits"]
    C --> G["Generalized Hurst exponent"]
    D --> H["Mass exponent / nonlinearity"]
    E --> I["Multifractal spectrum"]
```

## Teaching Sentence

> MFDFA turns local residual fluctuations around trends into scale-dependent measures, then asks whether small and large fluctuations obey the same scaling rules.

