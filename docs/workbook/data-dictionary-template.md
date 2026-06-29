# Data Dictionary Template

Use this template to map a dataset onto the workbook workflow.

| Concept | Example Column | Your Column | Required? | Notes |
|---|---|---|---|---|
| Participant ID | participant_id |  | Yes | Unique participant identifier. |
| Condition | condition |  | Usually | Experimental condition or group. |
| Trial number | trial_number |  | For trial-level data | Needed for response-time series. |
| Timestamp | timestamp |  | For continuous data | Needed for movement and eye-tracking series. |
| Response time | rt_ms |  | If analyzing RT | Use consistent units. |
| Accuracy | accuracy |  | If relevant | Define correct/incorrect coding. |
| Eye x-position | gaze_x |  | If analyzing gaze | Note coordinate system. |
| Eye y-position | gaze_y |  | If analyzing gaze | Note coordinate system. |
| Fixation duration | fixation_duration_ms |  | If analyzing fixations | Event-level eye metric. |
| Saccade amplitude | saccade_amplitude |  | If analyzing saccades | Specify units. |
| Body movement | movement_magnitude |  | If analyzing movement | Define how computed. |

