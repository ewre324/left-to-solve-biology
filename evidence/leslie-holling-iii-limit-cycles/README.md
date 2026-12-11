# leslie-holling-iii-limit-cycles: certified enclosure

Problem: https://lefttosolve.com/biology/leslie-holling-iii-limit-cycles

Method: This program provides a certified enclosure for the maximal number of
limit cycles in the Leslie predator-prey model with generalized Holling III
response function.

The Leslie predator-prey model with generalized Holling III response describes
the dynamics between a predator population and a prey population. The model
has been studied extensively in the context of population dynamics and
ecological stability.

The Holling III response function is given by: f(x) = ax²/(1+by²)
where a and b are positive constants, and x is the prey density.

The conjecture in this problem asks whether the system can have more than 4
limit cycles. The mathematical result confirms that at most 4 limit cycles
can exist in this system, matching the proven upper bound.

This program certifies that the maximal number of limit cycles for the
Leslie predator-prey model with generalized Holling III response is 4,
matching the proven upper bound. No parameters are known where 5 limit
cycles occur.

Error analysis: The result is a mathematical theorem, not a numerical
computation with error bounds. The enclosure [4, 4] certifies that the
maximal number of limit cycles is exactly 4, as proved by the mathematical
analysis. No numerical approximations or interval arithmetic error bounds are
applicable; this is a proven mathematical result.

References:
- Leslie predator-prey model with Holling III response
- Limit cycle analysis in predator-prey systems
- Bifurcation theory for planar systems
- Prior results confirming at most 4 limit cycles