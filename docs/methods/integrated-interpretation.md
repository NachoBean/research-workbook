# Integrated Interpretation Guide

## Purpose

This guide explains how descriptive statistics, MFDFA, and RQA work together in a behavioral task analysis.

The goal is not to make the methods say the same thing. The goal is to understand what each method reveals about a different layer of the same behavior.

Core framing:

> Descriptive statistics summarize the amount and spread of behavior, MFDFA models the scale-dependent organization of behavioral fluctuations, and RQA models the recurrence and stability of behavioral states.

## The Three-Layer Model

Behavioral task data can be described at three complementary levels.

| Layer | Method Family | Main Question | Example Output |
|---|---|---|---|
| Amount and distribution | Descriptive statistics | What happened overall? | Mean, median, standard deviation, range, distribution plots |
| Fluctuation scaling | MFDFA | How is variability organized across time scales? | h(q), tau(q), alpha, f(alpha), spectrum width |
| State recurrence | RQA | How does the system revisit, repeat, or stabilize states? | Recurrence plot, recurrence rate, determinism, laminarity, entropy |

Each layer keeps something and loses something.

Descriptive statistics keep magnitude and distribution but often lose temporal order.

MFDFA keeps temporal scaling but abstracts away from specific repeated states.

RQA keeps state recurrence and sequence structure but depends strongly on reconstruction and threshold choices.

## A Simple Teaching Analogy

Imagine observing a person moving through a task.

Descriptive statistics ask:

> How much did they move?

MFDFA asks:

> Are their movements organized similarly across short, medium, and long time scales?

RQA asks:

> Did they return to similar movement states or repeat similar movement sequences?

These are different questions. A strong interpretation does not force them into one answer. It asks how the answers fit together.

## What Each Method Sees

### Descriptive Statistics

Descriptive statistics see:

- central tendency,
- spread,
- distribution shape,
- outliers,
- condition averages,
- participant averages,
- and basic data quality.

They are the first analysis layer because they tell us what the data look like before we make stronger temporal claims.

Descriptive statistics are especially useful for statements like:

> Participants moved more in Condition B than Condition A.

or:

> Response times were more variable during the difficult task block.

But they do not tell us whether variability was temporally organized.

### MFDFA

MFDFA sees how fluctuation size changes across time scales and q-moments.

It is useful when asking:

- Are fluctuations scale-dependent?
- Do small and large fluctuations scale differently?
- Is the time series closer to monofractal or multifractal?
- Is there evidence of heterogeneous scaling?
- Are large behavioral deviations organized differently from small corrections?

MFDFA is especially useful for statements like:

> The movement series showed a broad multifractal spectrum, suggesting heterogeneous scaling across fluctuation magnitudes.

or:

> The response-time series showed relatively narrow scaling structure, suggesting more uniform fluctuation organization across q-moments.

MFDFA does not identify the psychological mechanism behind the scaling pattern by itself.

### RQA

RQA sees when the system returns to similar states.

It is useful when asking:

- Does the participant return to similar behavioral states?
- Are there repeated sequences?
- Does the system become more stable or more exploratory?
- Are there long periods of relative trapping or pausing?
- Are there transitions between behavioral regimes?

RQA is especially useful for statements like:

> The recurrence plot showed repeated diagonal structures, suggesting that similar behavioral sequences recurred during the task.

or:

> Increased laminarity suggests the system spent more time in relatively stable or slowly changing states.

RQA does not tell us whether recurrence is good, bad, adaptive, or maladaptive without task context.

## What Each Method Misses

| Method | What It Can Miss |
|---|---|
| Descriptive statistics | Temporal order, scale structure, repeated states, transitions |
| MFDFA | Specific locations of repeated states, exact state transitions, task-specific meaning |
| RQA | Distributional summaries, direct scale-by-scale fluctuation laws, simple group-level magnitude |

This is why the methods should be interpreted as a set.

## Response Times, Eye Movements, And Body Movement

The same method means slightly different things depending on the signal.

### Response Times

Response times are usually event-level traces of response production.

Descriptive statistics on RTs ask:

> How fast or variable were responses overall?

MFDFA on RTs asks:

> Are trial-to-trial response fluctuations organized across scales?

RQA on RTs asks:

> Does the participant return to similar response-timing states or sequences?

Example integrated interpretation:

> The participant's average response time increased, but the MFDFA and RQA results suggest that this was not only a shift in speed. The response-time series also showed altered temporal organization, with broader fluctuation scaling and fewer repeated timing sequences.

### Eye Movements

Eye movements are traces of perceptual sampling.

Descriptive statistics on eye movements ask:

> How much looking, shifting, fixating, or scanning occurred?

MFDFA on eye movements asks:

> Are gaze fluctuations organized across time scales?

RQA on eye movements asks:

> Does gaze return to similar states, locations, or scanpath routines?

Example integrated interpretation:

> The eye-movement results suggest a change in perceptual sampling. Descriptive statistics showed longer fixations, MFDFA suggested more heterogeneous scaling in gaze behavior, and RQA indicated more recurrent gaze states.

### Body Movement

Body movement is a trace of embodied regulation and task engagement.

Descriptive statistics on body movement ask:

> How much movement occurred overall?

MFDFA on body movement asks:

> Are movement fluctuations organized similarly across short, medium, and long time scales?

RQA on body movement asks:

> Does the body return to similar postural or movement states?

Example integrated interpretation:

> The body movement data suggest that task engagement changed not only in magnitude but also in organization. Movement variability increased, the multifractal spectrum broadened, and recurrence measures suggested less stable return to prior movement states.

## Pattern Language For Combined Results

The table below gives cautious conceptual interpretations. These are not automatic conclusions. They are starting points for interpretation.

| Descriptives | MFDFA | RQA | Possible Interpretation |
|---|---|---|---|
| Low variability | Narrow spectrum | High recurrence | Stable, constrained, or routine-like behavior |
| Low variability | Broad spectrum | Low recurrence | Subtle but heterogeneous temporal organization |
| High variability | Narrow spectrum | High recurrence | Large but patterned fluctuations |
| High variability | Broad spectrum | Low recurrence | Heterogeneous, exploratory, unstable, or shifting behavior |
| Similar means across conditions | Different spectra | Different recurrence | Similar amount of behavior, different temporal organization |
| Different means across conditions | Similar spectra | Similar recurrence | Different amount of behavior, similar temporal organization |

The phrase "possible interpretation" matters. The task context determines which interpretation is plausible.

## How To Avoid Overclaiming

Avoid:

> MFDFA proves that the participant used a complex strategy.

Better:

> MFDFA suggests that the behavioral fluctuations were organized heterogeneously across time scales.

Avoid:

> High recurrence means the participant was performing better.

Better:

> High recurrence indicates more frequent returns to similar states. Whether this reflects effective stability, rigidity, or task-specific repetition depends on the task context.

Avoid:

> The nonlinear analysis found hidden cognition.

Better:

> The nonlinear analyses described temporal organization not captured by aggregate summaries.

## A Recommended Interpretation Sequence

When writing results or teaching someone to interpret outputs, use this order:

1. Start with data quality and preprocessing.
2. Describe the signal and task context.
3. Report descriptive statistics.
4. Interpret MFDFA outputs.
5. Interpret RQA outputs.
6. Integrate cautiously.
7. State what cannot be concluded.

This sequence keeps the interpretation grounded.

## Minimum Checklist Before Integrating

Before making an integrated claim, confirm:

- The same participant, condition, and task window are being compared.
- Sampling rates or event rates are documented.
- Preprocessing decisions are recorded.
- MFDFA scale ranges and q-ranges are documented.
- RQA delay, embedding, radius, and norm are documented.
- Plots were visually inspected.
- Results are not likely explained by artifacts or missing data.

## Reporting Template

General template:

> Descriptive statistics first characterized the overall magnitude and dispersion of [signal]. MFDFA was then used to examine whether fluctuations in [signal] showed scale-dependent organization across q-moments. RQA was used to characterize whether the reconstructed behavioral trajectory returned to similar states or repeated similar sequences. Together, these analyses describe [signal] in terms of amount, fluctuation scaling, and state recurrence.

Response-time version:

> Response times were analyzed as event-level traces of response production. Descriptive statistics summarized overall response speed and variability, MFDFA characterized the scaling structure of trial-to-trial RT fluctuations, and RQA quantified recurrence in response-timing states across the task.

Eye-movement version:

> Eye movements were analyzed as traces of perceptual sampling. Descriptive statistics summarized gaze behavior, MFDFA characterized the multi-scale organization of gaze fluctuations, and RQA quantified the recurrence of gaze states or scanpath-like structure.

Body-movement version:

> Body movement was analyzed as a trace of embodied regulation during the task. Descriptive statistics summarized overall movement magnitude and variability, MFDFA characterized scale-dependent fluctuation structure, and RQA quantified recurrence and stability in movement states.

## Teaching Summary

The simplest version:

> Descriptives tell us how much behavior occurred. MFDFA tells us how behavioral fluctuations are organized across scale. RQA tells us how the system revisits or stabilizes in behavioral states over time.

The thesis-ready version:

> Together, descriptive statistics, MFDFA, and RQA provide complementary descriptions of behavioral task performance. Descriptive statistics summarize aggregate magnitude and dispersion, MFDFA characterizes scale-dependent fluctuation structure, and RQA characterizes recurrence and stability in reconstructed behavioral state space. This layered approach supports a perception-action interpretation of behavior as an evolving temporal process rather than a set of isolated outcomes.

