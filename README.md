# Autonomous collision avoidance for a small LEO satellite

**Status:** in development, Phase 0 (requirements) · started December 2026 · MATLAB / Simulink

## The problem

Low Earth orbit is getting crowded. Space surveillance networks now track more than 40,000 objects, and satellites have to get out of each other's way more and more often: in the twelve months to May 2026, Starlink alone performed over 355,000 collision-avoidance maneuvers, more than 40 per satellite.

Every warning arrives as a *probability*, never a certainty, because nobody knows exactly where each object is. So the operator has to choose:

- **move**: spend fuel, interrupt the mission, and possibly create new close approaches;
- **wait**: accept a small but real risk of losing the satellite and creating a cloud of debris.

There is no agreed answer on where to draw the line. NASA requires action when the probability of collision exceeds 1 in 10,000; SpaceX maneuvers above 3 in 10 million, a threshold about 300 times lower. Most of the process (finding close approaches, computing the risk, planning a maneuver) is already automated, but the go/no-go decision often still rests with analysts on call around the clock. Automating that decision is what ESA (CREAM programme) and companies such as GMV, LeoLabs, Kayhan Space and Neuraspace are working on now.

A concrete example: in one week (11–18 December 2026), the public CelesTrak SOCRATES service predicted **170 close approaches within 5 km** for ESA's Φsat-2 CubeSat, the closest at **251 m** from a Starlink satellite.

## What this project does

A MATLAB/Simulink tool that, for one small satellite in low Earth orbit:

1. **Screens** the next 7 days for dangerous close approaches.
2. **Computes** the probability of collision of each one.
3. **Plans** the smallest avoidance maneuver, including the return to the original orbit.
4. **Decides** whether to maneuver, comparing two policies:
   - **A, fixed threshold:** maneuver as soon as the probability exceeds a set value;
   - **B, fuel- and uncertainty-aware:** if there is time, wait for the next orbit update, and keep a fuel reserve.

Steps 1–3 exist in many tools. Step 4 is the core of the project: for each policy it measures how many maneuvers, how much fuel and how much residual risk a satellite accepts over time.

## How it is tested

| Data | What it tests |
| --- | --- |
| **A real orbit:** ESA's Φsat-2 (NORAD 60470), public orbital data (TLE) from Space-Track and CelesTrak, with a hypothetical propulsion module | The full chain: screening → probability → maneuver |
| **Real alerts:** ESA's public Kelvins Collision Avoidance Challenge dataset, conjunction data messages received by ESA in 2015–2019 | The decision policy, on real risk histories |

Results will include a sensitivity analysis on the threshold (1 in 10,000 against 3 in 10 million).

## Roadmap

| Phase | Content | Status |
| --- | --- | --- |
| 0 | Requirements: reference satellite, thresholds, metrics | In progress |
| 1 | Study: orbits and perturbations, reference frames, TLE and SGP4, relative motion, covariance, probability of collision | Dec 2026 – Jan 2027 |
| 2 | Data: TLE, SOCRATES, covariance scenarios, Kelvins dataset | Planned |
| 3 | Conjunction screening | Planned |
| 4 | Probability of collision (2D integral and Monte Carlo) | Planned |
| 5 | Avoidance maneuver planning | Planned |
| 6 | Decision logic in Simulink / Stateflow | Planned |
| 7 | Validation, sensitivity analysis, report | Planned |

## Beyond the first version

The same core (estimate the risk, plan a maneuver, decide under uncertainty with limited fuel) extends to constellations that share a fuel budget, coordination between operators, low-thrust electric propulsion, on-board autonomy, and close-range safety in rendezvous and servicing missions.

## Repository layout

```
docs/      requirements and design notes
studio/    study scripts, each with a verification case
src/       functions of the tool
tests/     unit tests
data/      downloaded data (not versioned)
```

Orbital data is not redistributed here, in line with the Space-Track user agreement: the scripts download it with your own account.

## Requirements
MATLAB R2024b, Aerospace Toolbox and Satellite Communications Toolbox, Simulink, Stateflow, Optimization Toolbox.


## Author

Mattia Mingolla, BSc student in Aerospace Engineering, University of Padova.
