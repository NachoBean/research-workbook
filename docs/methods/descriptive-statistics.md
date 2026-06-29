# Descriptive Statistics

## Purpose

Descriptive statistics are the first layer of behavioral analysis. They summarize what is present in the data before we make stronger claims about temporal organization, nonlinear structure, or perception-action dynamics.

In this workbook, descriptive statistics answer:

> What happened overall, how much did it vary, and what does the distribution look like?

They are not a lesser analysis. They are the foundation that helps us understand whether later MFDFA and RQA results are interpretable.

## Why Start Here?

Before asking whether a behavioral signal has scale-dependent fluctuations or recurrent state structure, we need to know basic things:

- How many observations are there?
- Are there missing values?
- What are the typical values?
- How spread out are the values?
- Are there extreme values?
- Are values comparable across participants and conditions?
- Does the distribution look symmetric, skewed, bounded, or multimodal?
- Is the measurement unit clear?

Without this layer, nonlinear analyses can become detached from the actual data.

## What Descriptive Statistics Preserve And Lose

Descriptive statistics preserve:

- magnitude,
- spread,
- distribution shape,
- group or condition differences,
- outliers,
- and simple summaries of data quality.

Descriptive statistics often lose:

- temporal order,
- scale-dependent fluctuation structure,
- recurrence of states,
- sequences,
- regime shifts,
- and local transitions.

This is why they are necessary but not sufficient for a time-evolving perception-action account.

## Core Measures

Assume a behavioral variable:

```text
x1, x2, x3, ..., xN
```

Examples:

- response times,
- fixation durations,
- saccade amplitudes,
- movement magnitudes,
- trial-level error distances,
- posture sway values,
- pupil diameter samples.

## Count

The count is the number of usable observations:

```text
N
```

This is the first statistic to inspect.

A time series with too few observations may support simple summaries but not MFDFA or RQA.

Report:

- total observations,
- observations removed,
- observations retained,
- observations per participant,
- observations per condition.

## Mean

The mean is the arithmetic average:

\[
\bar{x} = \frac{1}{N}\sum_{i=1}^{N}x_i
\]

Plain-language meaning:

> The mean tells us the average value of the variable.

Example:

> The mean response time was 620 ms.

Useful for:

- typical magnitude,
- condition comparisons,
- simple summaries,
- models that assume approximate symmetry.

Limitations:

- sensitive to extreme values,
- can hide skew,
- can hide multiple subgroups,
- does not preserve temporal order.

## Median

The median is the middle value after sorting the data.

Plain-language meaning:

> The median tells us the central value that splits the data in half.

Useful for:

- skewed data,
- response times,
- bounded measures,
- data with outliers.

Example:

> The median response time was 580 ms, which was lower than the mean, suggesting a right-skewed distribution.

## Standard Deviation

The standard deviation describes typical spread around the mean:

\[
SD = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(x_i-\bar{x})^2}
\]

Plain-language meaning:

> The standard deviation tells us how far values typically fall from the mean.

Useful for:

- overall variability,
- comparing dispersion across conditions,
- understanding whether behavior is tightly clustered or widely spread.

Limitations:

- sensitive to outliers,
- assumes spread around the mean is meaningful,
- does not say whether variability is temporally organized.

Important teaching point:

> A high standard deviation tells us that values are spread out. It does not tell us whether that spread is random, rhythmic, bursty, recurrent, or scale-structured.

## Variance

Variance is the squared standard deviation:

\[
s^2 = \frac{1}{N-1}\sum_{i=1}^{N}(x_i-\bar{x})^2
\]

Variance is useful mathematically, but standard deviation is often easier to interpret because it is in the original units after taking the square root.

## Range

The range is:

\[
Range = max(x) - min(x)
\]

Plain-language meaning:

> The range tells us the total span between the smallest and largest observed values.

Range is easy to understand but highly sensitive to extreme values.

## Interquartile Range

The interquartile range, or IQR, is:

\[
IQR = Q3 - Q1
\]

where \(Q1\) is the 25th percentile and \(Q3\) is the 75th percentile.

Plain-language meaning:

> The IQR describes the spread of the middle 50 percent of the data.

It is useful for skewed or outlier-prone behavioral variables.

## Minimum And Maximum

Minimum and maximum values help identify:

- impossible values,
- sensor artifacts,
- coding errors,
- extreme responses,
- task-specific boundaries.

Examples:

- negative response times,
- fixation durations of 0 ms,
- gaze coordinates outside the screen,
- movement values beyond sensor range.

## Distribution Shape

Distribution shape tells us how values are arranged.

Important shapes:

- symmetric,
- skewed,
- heavy-tailed,
- bimodal,
- bounded,
- zero-inflated,
- truncated.

Response times are often right-skewed. Eye-tracking variables may be bounded by screen dimensions or event definitions. Movement magnitude may have many small values and fewer large bursts.

## Skewness

Skewness describes asymmetry.

Right-skewed:

> Many smaller values with a tail of large values.

Left-skewed:

> Many larger values with a tail of small values.

For response times, right skew often reflects occasional slow responses, hesitations, or difficult trials.

## Outliers

Outliers are values that are unusual relative to the rest of the data.

They may reflect:

- meaningful behavior,
- task difficulty,
- sensor artifacts,
- data entry errors,
- missed responses,
- calibration failures,
- or preprocessing mistakes.

Do not remove outliers just because they are inconvenient.

Document:

- rule used,
- number removed,
- reason for removal,
- whether removal was done before or after aggregation,
- whether conclusions changed.

## Visual Summaries

Descriptive statistics should usually be paired with plots.

Recommended visual checks:

| Plot | Use |
|---|---|
| Histogram | Distribution shape |
| Density plot | Smooth distribution comparison |
| Boxplot | Median, IQR, outliers |
| Violin plot | Distribution shape and spread |
| Scatter or strip plot | Individual observations |
| Line plot over time/trial | Temporal drift or obvious changes |
| Participant-level dot plot | Individual differences |

For time-series work, a line plot over time is especially important. Even though descriptive statistics summarize values, the analyst should still inspect the temporal order before moving on.

## Descriptives For Different Signals

### Response Times

Response-time descriptives usually include:

- count of valid trials,
- mean RT,
- median RT,
- SD,
- IQR,
- minimum and maximum,
- accuracy or error rate if relevant,
- exclusion count.

Interpretive focus:

> Response-time descriptives characterize overall response speed and variability.

Important caution:

> RT distributions are often skewed, so median and IQR are often important companions to mean and SD.

### Eye Movements

Eye-movement descriptives depend on the metric.

For fixation duration:

- mean fixation duration,
- median fixation duration,
- fixation count,
- total fixation time,
- SD or IQR.

For saccade amplitude:

- mean amplitude,
- median amplitude,
- range,
- distribution shape.

For gaze coordinates:

- spatial dispersion,
- proportion of samples in areas of interest,
- missing samples,
- calibration quality checks.

Interpretive focus:

> Eye-movement descriptives characterize the amount and distribution of perceptual sampling.

Important caution:

> Eye-tracking data are sensitive to missingness, calibration quality, blink handling, and event-detection algorithms.

### Body Movement

Body-movement descriptives may include:

- mean movement magnitude,
- SD of movement magnitude,
- total movement,
- movement range,
- peak movement,
- proportion of stillness or low-movement samples,
- distribution of movement bursts.

Interpretive focus:

> Body-movement descriptives characterize the amount and spread of embodied regulation during the task.

Important caution:

> Movement magnitude can depend heavily on sensor placement, filtering, sampling rate, posture, and task constraints.

## Descriptives And Perception-Action

In a perception-action framework, descriptive statistics help establish the basic behavioral context.

They can support claims like:

- participants moved more under one task condition,
- gaze was more dispersed during search,
- response times were slower during difficult trials,
- movement variability increased during uncertainty.

But they cannot, by themselves, support claims like:

- the system became more recurrent,
- behavior became more multifractal,
- the participant shifted state-space regimes,
- or the system showed long-range dependence.

Those claims require temporal analyses such as RQA or MFDFA.

## A Key Teaching Distinction

Two time series can have the same mean and standard deviation but different temporal organization.

Example:

```text
Series A: steady oscillation around the mean
Series B: long quiet periods interrupted by bursts
```

Both may have similar descriptive statistics.

But MFDFA and RQA may tell different stories:

- MFDFA may reveal different scale structure.
- RQA may reveal different recurrence patterns.

This is why descriptive statistics are the beginning of interpretation, not the end.

## Minimum Reporting Set

For most behavioral variables, report:

- N,
- missingness,
- mean,
- median,
- SD,
- IQR,
- minimum,
- maximum,
- relevant exclusions,
- and at least one distribution plot.

For time-series variables, also report:

- sampling rate or event order,
- series length,
- time span,
- obvious temporal drift or artifacts,
- preprocessing applied.

## Common Mistakes

### Mistake 1: Reporting Only The Mean

Problem:

> The mean hides spread, skew, outliers, and distribution shape.

Better:

> Report mean with SD and median with IQR when appropriate.

### Mistake 2: Treating SD As Temporal Structure

Problem:

> A standard deviation tells us spread, not temporal organization.

Better:

> Use SD to summarize dispersion, then use MFDFA or RQA to analyze temporal organization.

### Mistake 3: Removing Outliers Without Documentation

Problem:

> Outlier removal can change conclusions and must be justified.

Better:

> State the rule, rationale, and number of observations removed.

### Mistake 4: Ignoring Participant-Level Patterns

Problem:

> Group means can hide individual differences.

Better:

> Inspect participant-level summaries and plots.

### Mistake 5: Skipping Data Quality Checks

Problem:

> Later analyses may interpret artifacts as dynamics.

Better:

> Check missingness, impossible values, time order, sensor artifacts, and distribution shape first.

## Reporting Templates

### General

> Descriptive statistics were used to characterize the overall magnitude, dispersion, and distribution of [variable]. We report count, mean, median, standard deviation, interquartile range, minimum, maximum, and missingness to establish the basic structure of the data prior to temporal analyses.

### Response Times

> Response-time descriptives summarized overall response speed and variability. Because response-time distributions are commonly skewed, both mean/standard deviation and median/interquartile range were inspected.

### Eye Movements

> Eye-movement descriptives summarized the amount and distribution of perceptual sampling. Missing samples, event counts, and distribution shape were inspected before temporal analyses were conducted.

### Body Movement

> Body-movement descriptives summarized overall movement magnitude and variability. These summaries provided a baseline for later analyses of scale-dependent fluctuation structure and recurrent movement states.

## Transition To MFDFA And RQA

Descriptive statistics tell us what the behavioral values look like overall.

MFDFA and RQA ask what happens when temporal order is kept.

The bridge is:

> Once we know the amount, spread, and distribution of behavior, we can ask whether that behavior is organized across time scales or recurrent states.

