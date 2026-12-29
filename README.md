# Quadruped Inverse Kinematics

A robotics research and modeling workspace for a **quadruped walking robot**, combining a **MATLAB 2-DOF single-leg inverse kinematics (IK) simulation** with a curated literature library covering kinematics, mechanics, CPG/adaptive gait control, reinforcement learning, and a prototype development roadmap.

---

## Repository Structure

```text
Quadruped-Inverse-Kinematics/
├── Work/
│   └── Archit/
│       └── quadruped.m        # 2-DOF single-leg IK calculation & 3D plot
└── Resources/
    ├── Detailed_Prototype_Roadmap.pdf
    ├── WhatsApp Image 2026-03-10 at 9.02.21 PM.jpeg
    ├── Books/
    │   └── robotics ciraj.pdf
    ├── CAD/                   # Reserved for CAD assemblies (currently empty)
    ├── Control/
    │   ├── 10.17694-bajece.401992-435563 (1).pdf
    │   ├── Generation of Adaptive Gait Patterns for Quadruped Robot with CPG Network Including Motor Dynamic Model.pdf
    │   └── matecconf_iccma2016_03004 (1).pdf
    ├── Kinematics/
    │   ├── IRJET-V11I1046 (1).pdf
    │   ├── j_moin.pdf
    │   ├── Quadruped_Report.pdf
    │   └── Study on Kinematics-based Symbolic Computation–driven.pdf
    ├── Mechanics/
    │   ├── A Real-Time Kinematics on the Translational Crawl Motion of a Quadruped Robot.pdf
    │   └── Analysis and Design of Hydraulic System of a Hydraulically Actuated.pdf
    ├── Miscellaneous/
    │   └── Neural Sim Augmenting Differentiable Simulator with Neural Networks.pdf
    └── Reinforcement_Learning/
        └── ARACTINGI Michel_compressed (1).pdf
```

---

## Simulation Overview (`Work/Archit/quadruped.m`)

The script implements a geometric **2-DOF single-leg inverse kinematics** model based on *Heliyon 4 (2018) e01053*:

- **Link lengths (cm):**
  - Thigh link `a1 = 5.5 cm`
  - Shank/leg link `a2 = 9.0 cm`
- **Default foot target (relative to hip origin):**
  - `(x_target, y_target, z_target) = (8.0, 6.0, -10.0) cm`
- **Joint angle equations:**
  - Hip yaw angle: $\theta_1 = \operatorname{atan2}(y_{\text{target}},\, x_{\text{target}})$
  - Horizontal reach: $r = \sqrt{x_{\text{target}}^2 + y_{\text{target}}^2}$
  - Knee pitch angle: $\theta_2 = \operatorname{atan2}(z_{\text{target}},\, r - a_1)$
- **Outputs:**
  - Prints computed hip (`t1`) and knee (`t2`) angles in degrees to the Command Window.
  - Renders a 3D stick-diagram plot (`plot3`) showing the hip origin, knee joint, foot target, thigh link (red), and shank link (blue) with `axis equal`.

---

## Requirements

- **MATLAB** (base installation; no extra toolboxes required)

---

## Usage

```matlab
cd('/path/to/Quadruped-Inverse-Kinematics/Work/Archit')
quadruped
```

To evaluate a different foot pose or leg geometry, edit `a1`, `a2`, `x_target`, `y_target`, and `z_target` at the top of `Work/Archit/quadruped.m` and re-run.

---

## Notes

- Two filenames under `Resources/Control/` and `Resources/Mechanics/` contain embedded newline characters from download; consider normalizing filenames if automating scripts or version control across platforms.
- `Resources/CAD/` is currently empty and reserved for future mechanical CAD files.
- Note that the current IK formulation assumes a simplified 2-DOF joint angle approximation (`atan2(z, r - a1)`); it does not yet enforce the link-length constraint `a2` via the law of cosines or check workspace reachability limits.
