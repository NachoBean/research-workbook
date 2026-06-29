# MFDFA Workflow

## Purpose

Use this workflow to run and document multifractal detrended fluctuation analysis on a behavioral time series.

## Analyst Notes

- Dataset:
- Analyst:
- Date:
- Task:
- Participant group:
- Condition(s):
- Signal:

## Step 1: Identify The Time Series

| Question | Answer |
|---|---|
| What variable will be analyzed? |  |
| Is it response time, eye movement, body movement, or another signal? |  |
| What are the units? |  |
| What is the time or trial order variable? |  |
| Is the series event-level or continuously sampled? |  |
| What is the sampling rate, if applicable? |  |
| What does a large fluctuation mean behaviorally? |  |
| What does a small fluctuation mean behaviorally? |  |

## Step 2: Confirm Readiness

| Check | Yes/No | Notes |
|---|---|---|
| Missing values handled |  |  |
| Outliers reviewed |  |  |
| Time order correct |  |  |
| Series length checked |  |  |
| Units consistent |  |  |
| Participant/condition segmentation decided |  |  |
| Descriptive statistics completed |  |  |

## Step 3: Choose Analysis Unit

Decide whether MFDFA is run on:

- each participant,
- each participant by condition,
- each task block,
- pooled data,
- or another unit.

Record decision:

```text

```

Warning:

> Do not pool series across participants unless the scientific reason is clear and the temporal order remains meaningful.

## Step 4: Choose Scales

Record scale choices.

| Scale Decision | Value |
|---|---|
| Minimum scale |  |
| Maximum scale |  |
| Number of scales |  |
| Linear or logarithmic spacing |  |
| Rationale |  |

Notes:

```text

```

## Step 5: Choose q-Range

Record q choices.

| q Decision | Value |
|---|---|
| Minimum q |  |
| Maximum q |  |
| q step |  |
| Was q = 0 handled correctly? |  |
| Rationale |  |

Recommended teaching start:

```text
q = -5 to +5
```

or, if the series is long and stable:

```text
q = -10 to +10
```

## Step 6: Choose Detrending Order

| Decision | Value |
|---|---|
| Polynomial order m |  |
| Rationale |  |
| Sensitivity check across m? |  |

Common starting point:

```text
m = 1
```

## Step 7: Run MFDFA

Record software or function:

| Item | Value |
|---|---|
| Software |  |
| Package |  |
| Function |  |
| Version |  |
| Code file |  |

Expected outputs:

- fluctuation function Fq,
- generalized Hurst exponent h(q),
- mass exponent tau(q),
- multifractal spectrum f(alpha).

## Step 8: Inspect Fluctuation Functions

Before interpreting the spectrum, inspect log-log plots of:

\[
F_q(s)
\]

against:

\[
s
\]

Questions:

| Diagnostic | Notes |
|---|---|
| Are scaling regions visually plausible? |  |
| Are fits unstable for extreme q values? |  |
| Are there crossovers? |  |
| Are small scales noisy? |  |
| Are large scales based on too few windows? |  |

## Step 9: Interpret h(q)

| h(q) Feature | Notes |
|---|---|
| Is h(q) flat or q-dependent? |  |
| Does h(q) decrease across q? |  |
| Are positive and negative q regions different? |  |
| Are extreme q values unstable? |  |

Plain-language interpretation:

```text

```

## Step 10: Interpret tau(q)

| tau(q) Feature | Notes |
|---|---|
| Approximately linear? |  |
| Curved/nonlinear? |  |
| Any unstable regions? |  |

Plain-language interpretation:

```text

```

## Step 11: Interpret The Multifractal Spectrum

| Spectrum Feature | Notes |
|---|---|
| alpha minimum |  |
| alpha maximum |  |
| spectrum width |  |
| peak location |  |
| left-side structure |  |
| right-side structure |  |
| asymmetry |  |

Interpretation prompts:

| Prompt | Notes |
|---|---|
| What do large fluctuations mean in this signal? |  |
| What do small fluctuations mean in this signal? |  |
| Does the spectrum suggest uniform or heterogeneous scaling? |  |
| Does asymmetry suggest large or small fluctuations contribute differently? |  |

## Step 12: Behavioral Interpretation

Write a cautious interpretation.

```text

```

Use this sentence frame:

> The MFDFA results suggest that [signal] showed [uniform/heterogeneous] scaling across q-moments. This indicates that [small and large fluctuations were organized similarly/differently] across the analyzed time scales. In this task context, large fluctuations may reflect [behavioral meaning], while small fluctuations may reflect [behavioral meaning].

## Step 13: Guardrail Check

Before reporting, confirm:

| Guardrail | Checked? |
|---|---|
| Descriptives were inspected first |  |
| Scale range documented |  |
| q-range documented |  |
| Detrending order documented |  |
| Fq(s) scaling inspected |  |
| Spectrum not overinterpreted |  |
| Task context included |  |
| Limitations stated |  |

## Step 14: Reporting Draft

```text
MFDFA was used to examine the scale-dependent organization of fluctuations in [signal]. The analysis used scales from [minimum scale] to [maximum scale], q values from [minimum q] to [maximum q], and polynomial detrending order [m]. We inspected the q-order fluctuation functions, h(q), tau(q), and the multifractal spectrum f(alpha). The results suggested [brief result], which was interpreted cautiously as evidence of [uniform/heterogeneous] fluctuation scaling in the context of [task].
```

