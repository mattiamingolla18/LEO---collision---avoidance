# Requirements

## Reference satellite

Hypothetical satellite on the orbit of ESA's Φsat-2 (NORAD 60470). The real Φsat-2 has no propulsion: the propulsion module is a design assumption.

### Orbital elements

Source: CelesTrak GP data (OMM, CSV), retrieved 14 December 2026. Mean elements, to be used with SGP4.

| Element | Value |
|---|---|
| Epoch | 2026-12-14 04:07:08 UTC |
| Inclination | 97.3625 deg |
| RAAN | 66.5138 deg |
| Eccentricity | 0.00013461 |
| Argument of perigee | 25.6990 deg |
| Mean anomaly | 334.4319 deg |
| Mean motion | 15.33281172 rev/day |

### Mean altitude

From the mean motion, with μ = 398600.44 km³/s² and Earth equatorial radius 6378.14 km (`src/altitudeFromMeanMotion.m`):

n = 1.11503e-3 rad/s → a = (μ / n²)^(1/3) = 6844.17 km → h = a − 6378.14 km = 466.03 km

### Predicted close approaches (SOCRATES)

CelesTrak SOCRATES run of 13 December 2026, window 12–19 December 2026, filtered with `src/filterSocrates.m`:

- 217 predicted close approaches within 5 km
- closest: 0.415 km with STARLINK-36377, TCA 2026-12-18 18:53 UTC
- 12 events with maximum collision probability above 1e-4

## Propulsion (design assumption)

| Parameter | Value | Note |
|---|---|---|
| Initial mass m0 | 10 kg | Φsat-2 (about 8.9 kg) plus a hypothetical propulsion module |
| Propellant | hydrazine monopropellant | Sutton & Biblarz, Rocket Propulsion Elements, §7.4 |
| Specific impulse Isp | 220 s | typical value for hydrazine monopropellant thrusters |
| Total Δv capacity | 88 m/s | |
| Propellant mass | 0.400 kg | rocket equation, for 88 m/s |
| Propellant per 1 m/s | 4.63 g | rocket equation |
| Annual Δv budget (avoidance + recovery) | 1 m/s per year | proposal, to be checked in Phase 5 |

Propellant mass from the rocket equation (`src/propellantMass.m`):
m_p = m0 · (1 − exp(−Δv / (Isp · g0))), with g0 = 9.80665 m/s² and Isp · g0 = 2157.5 m/s.

## Decision thresholds

| Threshold | Probability of collision | Action | Source |
|---|---|---|---|
| Alert | 1e-7 | event tracked and re-evaluated with new data | [NASA CARA](https://www.nasa.gov/cara/close-approach-risk-assessment) |
| Maneuver | 1e-4 | avoidance maneuver planned | [NASA CARA](https://www.nasa.gov/cara/close-approach-risk-assessment) |
| Sensitivity case | 3e-7 | maneuver threshold used by SpaceX for Starlink | [SpaceX report to the FCC](https://api-prod.fcc.gov/icfs-attachment/exp/api/v1/bff0244acfb947505791bf252f851ce6) |