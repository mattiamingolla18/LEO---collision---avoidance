# Autonomous collision avoidance for a small LEO satellite

![MATLAB](https://img.shields.io/badge/MATLAB-R2024b%2B-orange)
![Simulink](https://img.shields.io/badge/Simulink-Stateflow-blue)
![License: MIT](https://img.shields.io/badge/License-MIT-green)
![Status](https://img.shields.io/badge/status-in%20development-yellow)

**Status:** in development, Phase 0 (requirements) · MATLAB / Simulink

## The problem

Low Earth orbit is crowded: more than 40,000 tracked objects, and over 355,000 avoidance maneuvers by Starlink alone in the year to May 2026. Every warning is a *probability* of collision, so operators must choose between moving (fuel, mission downtime) and waiting (risk). There is no agreed threshold: NASA acts above 1 in 10,000, SpaceX above 3 in 10 million. Automating this go/no-go decision is what ESA and companies such as GMV, LeoLabs and Kayhan Space are working on now.

## What it does

For one small satellite in LEO, the tool screens the next 7 days for close approaches, computes the probability of collision, plans the smallest avoidance maneuver and decides whether to perform it. The core is the decision: a fixed-threshold policy is compared with one that also weighs fuel and uncertainty, in terms of maneuvers, fuel and residual risk.

```mermaid
flowchart LR
    TLE["Space-Track / CelesTrak<br/>orbital data (TLE, OMM)"] --> PROP["Orbit propagation<br/>SGP4, J2, drag"]
    PROP --> SCR["Conjunction screening<br/>time and distance of closest approach"]
    SOC["CelesTrak SOCRATES"] -. validation .-> SCR
    SCR --> PC["Collision probability<br/>covariance to Pc"]
    PC --> DEC{"Decision logic<br/>Stateflow, policy A or B"}
    CDM["ESA Kelvins dataset<br/>real conjunction messages"] --> DEC
    DEC -- maneuver --> MAN["Maneuver planner<br/>minimum delta-v and recovery"]
    MAN -- new orbit --> PROP
    DEC -- wait --> OUT["Metrics<br/>maneuvers, fuel, residual risk"]
    MAN --> OUT
```

## Data

- **Real orbit:** ESA's Φsat-2 CubeSat (NORAD 60470), public orbital data, hypothetical propulsion module. In one week of December 2026 it had 170 predicted close approaches within 5 km.
- **Real alerts:** ESA's Kelvins dataset of conjunction data messages (2015–2019), used to test the decision policy.

## Roadmap

**0 Requirements** (in progress) → 1 Study → 2 Data → 3 Screening → 4 Collision probability → 5 Maneuver planning → 6 Decision logic → 7 Validation

## Requirements

MATLAB R2024b or later, Aerospace Toolbox, Simulink, Stateflow. Orbital data is downloaded by the scripts with your own Space-Track account and is not redistributed.

## Author

Mattia Mingolla, BSc student in Aerospace Engineering, University of Padova.
