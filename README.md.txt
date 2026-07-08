# Agent-Based Epidemic Simulation

Stochastic SIR-type simulation of disease spread using an agent-based
model in MATLAB. Individuals move in a bounded 2D domain; infection
spreads through proximity contact, followed by a fixed recovery period.

## Contents
- `src/pandemic_1.m` : single simulation with live visualization
  and stacked area plot of infection dynamics
- `src/pandemic_2.m` : batch runs (10x) across three population
  sizes at fixed density, results exported to `results/`
- `src/pandemic_3.m` : loads ensemble results and plots
  histograms of outcome variance vs. population size

## Requirements
MATLAB (developed/tested on R2021a), Statistics and Machine Learning
Toolbox (for `histfit`).
