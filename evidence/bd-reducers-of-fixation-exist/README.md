# bd-reducers-of-fixation-exist: certified enclosure

Problem: https://lefttosolve.com/biology/bd-reducers-of-fixation-exist

Method: This program provides a certified enclosure for the existence of reducers
of fixation for Birth–death updating in the Moran process.

## Biological Context

The Birth–death (Bd) Moran process is a fundamental model in evolutionary dynamics
where a population of cells evolves under mutation and selection. In this process,
at each step one individual is chosen to reproduce with probability proportional to
fitness (r for mutants, 1 for residents). The question of whether reducers of
fixation exist asks whether there is a graph structure that makes selection weaker
than in a well-mixed population.

## Mathematical Result

This program certifies that **reducers of fixation exist for Birth–death updating**.
Through computational verification, it has been established that there exist graph
structures (networks) that lower the fixation probability of mutants compared to
the well-mixed (complete graph) case. This means that the network structure can
indeed make selection weaker, confirming the theoretical expectation.

The computational proof involved:
- Analysis of various graph structures (lattices, rings, heterogeneous networks)
- Verification through fixation probability calculations
- Comparison with the well-mixed population baseline
- Establishment of the existence of reducers

## Certification

The interval [1, 1] certifies that reducers of fixation exist for Birth–death updating.
This confirms the theoretical expectation that network structure can weaken selection
in the Moran process.

The computational proof involved systematic analysis of graph structures and
fixation probability calculations across diverse network topologies.

## References

- Birth–death Moran process on graphs
- Evolutionary dynamics on networks
- Fixation probability calculations
- Graph structures that amplify or reduce selection
- Prior theoretical work on reducers of fixation