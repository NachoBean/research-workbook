# Unified Analysis Framework

## Purpose

This chapter explains how to use descriptive statistics, MFDFA, and RQA together as a coherent analysis framework for behavioral task data.

The purpose is not to stack methods for complexity. The purpose is to ask better questions at different levels of behavioral organization.

Core idea:

> Descriptive statistics describe amount and distribution. MFDFA describes scale-dependent fluctuation structure. RQA describes recurrent state structure. Together, they help characterize behavior as an evolving perception-action process.

## The Unified Question

When a participant performs a task, we can ask:

> What did the participant do, how did behavior fluctuate across time scales, and how did the system move through states?

This question has three layers.

| Layer | Question | Method |
|---|---|---|
| Amount | What happened overall? | Descriptive statistics |
| Scale | How were fluctuations organized across time scales? | MFDFA |
| State | How did the system revisit, stabilize, or transition between states? | RQA |

## The Core Map

```text
Observed behavioral time series
        |
        |-- Descriptive statistics -> amount, spread, distribution
        |
        |-- MFDFA -> scale-dependent fluctuation organization
        |
        |-- RQA -> recurrent state organization
        |
        v
Integrated perception-action interpretation
```

## Why These Methods Belong Together

Behavior can be variable in more than one way.

A signal can have:

- high or low average magnitude,
- high or low spread,
- uniform or heterogeneous scaling,
- recurrent or nonrecurrent state structure,
- stable or shifting regimes,
- repeated or disrupted sequences.

No single method captures all of this.

The unified framework is useful because two datasets can look similar at one layer and different at another.

Example:

> Two participants may have the same mean movement magnitude, but one may show broad multifractal scaling and low recurrence, while the other may show narrow scaling and high recurrence.

That means the amount of movement was similar, but the organization of movement was different.

## Same Mean, Different Dynamics

This is one of the most important conceptual examples.

Imagine two body-movement series.

Series A:

```text
steady repeated movement around a task routine
```

Series B:

```text
quiet periods interrupted by large bursts
```

They could have similar:

- mean,
- standard deviation,
- minimum,
- maximum.

But they may differ in:

- MFDFA spectrum width,
- h(q) dependence,
- recurrence rate,
- determinism,
- laminarity,
- recurrence plot structure.

Teaching sentence:

> Similar descriptive statistics do not guarantee similar temporal organization.

## Different Mean, Similar Dynamics

The reverse can also happen.

Two participants may differ in average movement level but still show similar temporal organization.

Example:

- Participant A moves more overall.
- Participant B moves less overall.
- Both show similar spectrum width and similar recurrence structures.

Teaching sentence:

> Different amounts of behavior do not necessarily imply different temporal dynamics.

## Integration Patterns

The table below gives cautious ways to think about combined results.

| Descriptives | MFDFA | RQA | Possible Interpretation |
|---|---|---|---|
| Low variability | Narrow spectrum | High recurrence | Stable, routine-like, or constrained behavior |
| Low variability | Broad spectrum | Low recurrence | Subtle but heterogeneous organization |
| High variability | Narrow spectrum | High recurrence | Large but patterned behavior |
| High variability | Broad spectrum | Low recurrence | Heterogeneous, exploratory, disrupted, or shifting behavior |
| Similar means | Different spectra | Different recurrence | Same amount, different organization |
| Different means | Similar spectra | Similar recurrence | Different amount, similar organization |
| High variability | Broad spectrum | High laminarity | Large fluctuations with state lingering or trapping |
| Low variability | Narrow spectrum | Low recurrence | Low-amplitude behavior without strong repeated states |

These are not conclusions. They are interpretation prompts.

## Signal-Specific Integration

### Response Times

For response times, the unified framework asks:

1. How fast or variable were responses overall?
2. Were trial-to-trial RT fluctuations organized across scales?
3. Did response timing return to similar states or repeated sequences?

Integrated interpretation:

> Response-time analyses describe the temporal organization of response production. Descriptives summarize speed and spread, MFDFA describes scale-dependent timing fluctuations, and RQA describes recurring response-timing states.

Possible pattern:

| Pattern | Interpretation Prompt |
|---|---|
| Slow mean RT + broad spectrum + low recurrence | Slower responses may reflect shifting or heterogeneous response organization. |
| Similar mean RT + different recurrence | Similar response speed may hide different response-timing regimes. |
| High RT variability + high determinism | Variable response timing may still follow repeated temporal sequences. |

### Eye Movements

For eye movements, the unified framework asks:

1. How much visual sampling occurred?
2. Were gaze or eye-movement fluctuations organized across scales?
3. Did gaze return to similar perceptual states or scanpath routines?

Integrated interpretation:

> Eye-movement analyses describe the temporal organization of perceptual sampling. Descriptives summarize gaze amount and dispersion, MFDFA describes scale-dependent sampling fluctuations, and RQA describes recurrence of gaze states or sampling routines.

Possible pattern:

| Pattern | Interpretation Prompt |
|---|---|
| Longer fixations + high laminarity | Sustained perceptual dwelling or stable fixation states may be present. |
| Broad spectrum + low recurrence | Gaze behavior may be heterogeneous and less routine-like. |
| Similar gaze dispersion + different RQA | Similar spatial spread may hide different scanpath recurrence. |

### Body Movement

For body movement, the unified framework asks:

1. How much movement occurred?
2. Were movement fluctuations organized across scales?
3. Did the body return to similar postural or movement states?

Integrated interpretation:

> Body-movement analyses describe embodied regulation during the task. Descriptives summarize movement amount and spread, MFDFA describes scale-dependent movement fluctuations, and RQA describes recurrence and stability of movement states.

Possible pattern:

| Pattern | Interpretation Prompt |
|---|---|
| High movement + broad spectrum + low recurrence | Movement may be large, heterogeneous, and less state-stable. |
| Low movement + high laminarity | The body may be stabilizing, holding, bracing, or remaining constrained. |
| Similar movement magnitude + different spectra | Same amount of movement may reflect different scaling organization. |

## Agreement And Disagreement Across Methods

Integrated interpretation becomes most useful when methods do not simply repeat each other.

### When Methods Agree

Example:

- high movement variability,
- broad spectrum,
- low recurrence.

Possible interpretation:

> The signal appears both variable in magnitude and heterogeneous in temporal organization, with fewer returns to similar states.

### When Methods Disagree

Example:

- low movement variability,
- broad spectrum,
- low recurrence.

Possible interpretation:

> Although behavior was low in overall magnitude, the temporal organization of small fluctuations may have been heterogeneous and less recurrent.

Disagreement is not a problem. It often reveals why multiple methods are useful.

## Interpretation Ladder

Use this ladder when writing.

### Level 1: Data Description

> The signal had [mean/median/spread/distribution].

### Level 2: Temporal Scaling

> The signal showed [narrow/broad/asymmetric] multifractal structure, suggesting [uniform/heterogeneous] fluctuation scaling.

### Level 3: State Recurrence

> The recurrence plot and RQA measures suggested [frequent/infrequent] returns to similar states and [more/less] repeated sequence structure.

### Level 4: Perception-Action Interpretation

> Together, these results suggest that the participant's engagement with the task was characterized by [stable routine/exploratory shifting/state lingering/heterogeneous regulation], interpreted cautiously in relation to the task constraints.

## Guardrails For Integrated Claims

Do:

- begin with descriptives,
- inspect plots before measures,
- document parameters,
- compare like with like,
- connect interpretation to the task,
- distinguish signal-level description from psychological mechanism.

Do not:

- claim that complexity is automatically good,
- call recurrence a mental state,
- interpret multifractal width without checking scaling,
- treat one method as confirming another unless they address the same construct,
- ignore missingness or preprocessing artifacts.

## Reporting Template

General:

> We used a layered analysis strategy to characterize [signal] during [task]. Descriptive statistics summarized overall magnitude, dispersion, and distribution. MFDFA characterized scale-dependent fluctuation structure across q-moments and time scales. RQA characterized recurrence, repetition, and stability in reconstructed behavioral state space. This combination allowed us to describe [signal] in terms of amount, scaling organization, and state recurrence.

Integrated result:

> Descriptive statistics indicated [descriptive result]. MFDFA suggested [scaling result], while RQA showed [recurrence result]. Together, these findings suggest [integrated interpretation], although the analyses remain descriptive of behavioral organization and do not by themselves identify a specific psychological mechanism.

Response-time version:

> For response times, the integrated analysis characterized response production at three levels: overall speed and variability, scale-dependent timing fluctuations, and recurrence of response-timing states.

Eye-movement version:

> For eye movements, the integrated analysis characterized perceptual sampling at three levels: amount and dispersion of gaze behavior, scale-dependent gaze fluctuations, and recurrence of gaze states or sampling routines.

Body-movement version:

> For body movement, the integrated analysis characterized embodied regulation at three levels: movement magnitude and dispersion, scale-dependent movement fluctuations, and recurrence of movement or postural states.

## Teaching Summary

Beginner version:

> Descriptives tell us what happened overall. MFDFA tells us how fluctuations scale. RQA tells us whether the system returned to similar states.

Research version:

> The unified framework treats observed behavior as a temporally organized trace of perception-action engagement. Descriptive statistics provide aggregate summaries, MFDFA estimates scale-dependent fluctuation organization, and RQA quantifies recurrent state structure. Together, these methods support a layered account of how behavior unfolds during task performance.
