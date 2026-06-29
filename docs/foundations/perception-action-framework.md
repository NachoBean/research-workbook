# Perception-Action Framework

## Why This Chapter Exists

This workbook uses descriptive statistics, MFDFA, and RQA to study behavioral task data. Before those methods can be interpreted well, the reader needs a conceptual model of what behavior is.

A simple but limited model treats behavior as a sequence:

```text
stimulus -> perception -> decision -> response
```

That model can be useful for some research questions, especially when the outcome of interest is a response time, accuracy score, or condition difference. However, it can hide something important: people do not only respond to tasks after perceiving them. They often perceive by acting.

Eye movements, head movements, postural adjustments, hand movements, and response timing are not merely leftovers after cognition has happened. They are part of how the participant samples information, maintains stability, adapts to task constraints, and produces action.

The purpose of this chapter is to give the workbook one coherent foundation:

> Behavior during a task is an evolving perception-action process. Observed movement, gaze, and response data are traces of how the person remains coupled to the task over time.

## The Basic Idea

Perception-action thinking begins with a practical claim:

> The organism and environment should be studied together.

The task is not just an external stimulus. The participant is not just an internal processor. The behavior we record comes from the ongoing relation between:

- the person,
- the task,
- the environment,
- available information,
- bodily movement,
- attention,
- action possibilities,
- constraints,
- feedback,
- and time.

In this framework, movement matters because movement changes what information is available. Eye movements change what is sampled visually. Postural movements change orientation and readiness. Hand movements change contact with tools and objects. Response timing reflects how the system resolves action under current task constraints.

This does not mean every movement is meaningful in a psychological sense. It means movement should not automatically be dismissed as noise. Some movement is measurement error. Some movement is incidental. But some movement is the system organizing itself in relation to the task.

## A Point-And-Click Mental Model

For a future webpage or navigable document, this chapter should become an interactive map with four clickable zones:

```text
Task Constraints <-> Perceptual Information <-> Movement <-> Response
        ^                                                       |
        |                                                       v
        ------------------- Feedback Over Time ------------------
```

Each zone would open a plain-language explanation:

- **Task Constraints:** What the participant is being asked to do.
- **Perceptual Information:** What information is available or sampled.
- **Movement:** How the body, eyes, or hands regulate contact with the task.
- **Response:** The event-level action recorded by the experiment.
- **Feedback Over Time:** How prior action changes later perception and behavior.

This makes the framework accessible to someone who does not want to navigate technical folders or code.

## Why Movement Is Not Just Output

In many traditional analyses, movement is treated as the result of earlier processes. The participant perceives, decides, and then moves.

The perception-action view shifts the emphasis:

> Movement is also a way of perceiving.

For example:

- A participant moves their eyes to gather visual information.
- A participant shifts posture to stabilize attention or prepare action.
- A participant slows down responses when uncertainty increases.
- A participant makes small corrective movements while maintaining task engagement.
- A participant repeats a movement pattern because it supports stable information pickup.

The important claim is not that every movement has a single cause. The important claim is that movement can reveal the organization of the task-performing system.

## Three Kinds Of Behavioral Trace

The workbook will often distinguish response-time, eye-movement, and body-movement data.

### Response Times

Response times are usually event-level measurements:

```text
trial 1 -> RT
trial 2 -> RT
trial 3 -> RT
```

They tell us how long the system took to resolve a response on each trial. They are valuable, but they are often sampled only once per trial.

In perception-action terms, response times are traces of response production.

They can reflect:

- decision difficulty,
- motor preparation,
- attentional fluctuation,
- uncertainty,
- fatigue,
- learning,
- strategy,
- and task adaptation.

But response time is usually a compressed outcome. Much of the perceptual and bodily regulation that produced the response may have happened before the recorded RT.

### Eye Movements

Eye movements are closer to the active sampling of information.

Depending on the metric, eye data may describe:

- where the participant looked,
- how long they fixated,
- how quickly gaze shifted,
- how often they returned to a region,
- how scanpaths changed,
- or how pupil diameter varied.

In perception-action terms, eye movements are traces of perceptual sampling.

They can reveal:

- exploration,
- fixation,
- comparison,
- uncertainty,
- search strategy,
- reorientation,
- attentional capture,
- and information pickup.

### Body Movements

Body movement includes posture, sway, head motion, hand motion, gross movement, or derived movement magnitude.

In perception-action terms, body movements are traces of embodied regulation.

They can reveal:

- stabilization,
- preparation,
- exploration,
- tension or bracing,
- fatigue,
- coordination,
- task engagement,
- or transitions between behavioral modes.

## Why Time Matters

If we collapse a behavioral series into a mean and standard deviation, we learn something useful:

- average amount,
- spread,
- distribution,
- condition differences,
- and possible outliers.

But we lose the order of events.

Consider two participants with the same mean movement and standard deviation.

Participant A might show steady, repeated, highly organized movement.

Participant B might show long quiet periods interrupted by sudden bursts.

Their descriptive statistics could look similar, but their task dynamics are very different.

This is why the workbook uses methods that preserve temporal structure.

## How The Three Analysis Families Fit

### Descriptive Statistics: Amount And Spread

Descriptive statistics answer:

> What happened overall?

They summarize center, spread, range, and distribution. They are essential, but they often flatten time.

Example interpretation:

> The participant showed greater movement variability in Condition B than Condition A.

That is useful, but incomplete. It does not tell us whether variability was rhythmic, bursty, persistent, exploratory, or state-like.

### MFDFA: Organization Across Scale

MFDFA answers:

> How are fluctuations organized across time scales?

It asks whether small, typical, and large fluctuations follow similar or different scaling rules. This matters because behavior may be organized differently at short, medium, and long time scales.

Example interpretation:

> The movement series showed broader multifractal structure, suggesting that the participant's fluctuations were not governed by one uniform scaling process.

In perception-action language, MFDFA helps describe the multi-scale organization of behavioral regulation.

### RQA: Recurrence Of States

RQA answers:

> How does the system return to, remain in, or transition between states?

It treats the time series as a trajectory through a reconstructed state space. It then asks when the system revisits similar states.

Example interpretation:

> The recurrence plot showed extended vertical structures, suggesting that the participant remained in similar movement states for longer periods.

In perception-action language, RQA helps describe stability, repetition, rigidity, exploration, and transition.

## The Complementary View

The three analysis families are not redundant.

| Method | What It Sees | What It Helps Us Say |
|---|---|---|
| Descriptive statistics | Overall amount and spread | How much behavior occurred and how variable it was. |
| MFDFA | Scale-dependent fluctuation structure | Whether variability is organized similarly or differently across time scales. |
| RQA | Recurrence and state structure | Whether the system revisits, repeats, stabilizes, or transitions between states. |

Together, they support a layered interpretation:

> Descriptive statistics describe the magnitude of behavior. MFDFA describes the scale structure of behavioral fluctuations. RQA describes the recurrence structure of behavioral states.

## A Working Example Without Data

Imagine a visual search task.

One participant has moderate average movement, a narrow multifractal spectrum, and a recurrence plot with stable repeated scan patterns.

A cautious interpretation might be:

> This pattern suggests a relatively consistent perceptual sampling routine. The participant moved enough to engage the task, but their fluctuations were fairly uniform across scales and their gaze or movement states recurred in a stable way.

Another participant has the same average movement, but a broad multifractal spectrum and a recurrence plot with disrupted blocks and short diagonal structures.

A cautious interpretation might be:

> Although the average movement level was similar, the temporal organization differed. The broader spectrum suggests more heterogeneous fluctuation structure, while the recurrence plot suggests less stable repetition of behavioral states. This could reflect more exploratory, unstable, or shifting task engagement, depending on the task context and data quality.

The point is not to diagnose the participant. The point is to see how temporal methods add structure to the interpretation.

## What This Framework Does Not Claim

This framework does not claim:

- that all variability is meaningful,
- that complexity is always better,
- that nonlinear measures reveal hidden psychological mechanisms by themselves,
- that movement data alone can explain perception,
- or that one method can establish a complete theory of behavior.

Instead, it claims:

> Temporal organization in behavior can be scientifically informative when interpreted carefully, in relation to the task, the measurement system, and the assumptions of each method.

## Interpretation Guardrails

Before interpreting movement, gaze, or response-time dynamics, ask:

1. What exactly was measured?
2. At what sampling rate or event rate?
3. What task constraints shaped the behavior?
4. What preprocessing changed the signal?
5. Is the series long enough for the selected analysis?
6. Are the parameter choices documented?
7. Could artifacts explain the pattern?
8. Does the interpretation stay close to the evidence?

## Reporting Language

Useful sentence frame:

> We interpret the behavioral time series as a trace of the participant's evolving perception-action engagement with the task. Descriptive statistics summarize overall magnitude and dispersion, while MFDFA and RQA preserve temporal organization by characterizing scale-dependent fluctuations and recurrent behavioral states, respectively.

More cautious version:

> These analyses do not identify a psychological mechanism on their own. Rather, they provide complementary descriptions of how observed behavior was organized over time under the constraints of the task.

## Key References To Build From

The workbook will develop citations gradually, but this chapter is primarily informed by:

- Gibson's ecological approach to perception and affordances.
- Dynamical and coordination-based approaches to behavior.
- State-space reconstruction and nonlinear time-series analysis.
- Recurrence plot and RQA methods.
- Multiscale approaches to behavioral variability.

