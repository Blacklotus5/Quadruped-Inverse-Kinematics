# Quadruped Inverse Kinematics

This workspace holds a MATLAB script for a simplified 2-DOF single-leg inverse kinematics (IK) model alongside a folder of collected papers and references on quadruped kinematics, mechanics, gait control, and reinforcement learning.

## Contents

- `Work/Archit/quadruped.m` - Computes hip and knee joint angles for a single leg target and draws a 3D stick plot.
- `Resources/Detailed_Prototype_Roadmap.pdf` - Prototype development roadmap.
- `Resources/Books/` - Reference textbook PDF.
- `Resources/CAD/` - Reserved for future CAD files (currently empty).
- `Resources/Control/` - Papers on adaptive gait patterns and CPG-based control.
- `Resources/Kinematics/` - Papers and reports on quadruped kinematics and symbolic modeling.
- `Resources/Mechanics/` - Papers on crawl motion and hydraulic actuation.
- `Resources/Miscellaneous/` - Reference paper on neural augmentation for differentiable simulators.
- `Resources/Reinforcement_Learning/` - Reference thesis/paper on reinforcement learning for locomotion.

## Simulation Details (`Work/Archit/quadruped.m`)

The script follows a geometric 2-DOF approximation based on Heliyon 4 (2018) e01053:

- Thigh link `a1 = 5.5 cm`
- Shank link `a2 = 9.0 cm`
- Default foot target relative to the hip: `(8.0, 6.0, -10.0) cm`
- Hip yaw: `t1 = atan2(y_target, x_target)`
- Horizontal reach: `r = sqrt(x_target^2 + y_target^2)`
- Knee pitch: `t2 = atan2(z_target, r - a1)`

When run, it prints `t1` and `t2` in degrees and draws a 3D line plot (`plot3` with `axis equal`) showing the hip, knee, foot target, thigh (red), and shank (blue).

## Requirements

- MATLAB (base installation; no extra toolboxes needed)

## How to Run

```matlab
cd('Work/Archit')
quadruped
```

Change `a1`, `a2`, `x_target`, `y_target`, or `z_target` at the top of `quadruped.m` to test other poses or dimensions.

## Notes

- The current IK equation uses the simplified `atan2(z, r - a1)` form and does not yet enforce the `a2` link-length constraint via the law of cosines or check workspace reachability.
- Two PDF filenames under `Resources/Control/` and `Resources/Mechanics/` contain newline characters from download; renaming them helps if you script across the folder.
