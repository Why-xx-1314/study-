# Where should the next dollar go?

[Chapter 2](README.md) · [Chapter 3 source data](../03-Baseline/Table_3-1.csv)

These exercises assume equally valuable tons of avoided methane. All costs are illustrative. Start with the units of the constraint.

## Discrete measures

| Source | First ton | Second ton | Third ton |
| --- | ---: | ---: | ---: |
| A | $100 | $300 | $600 |
| B | $200 | $400 | $700 |
| C | $150 | $250 | $500 |

Read each cell as the cost of the next ton. The costs rise within each source, so taking the cheapest available ton preserves the required sequence.

| Next ton | A1 | C1 | B1 | C2 | A2 | B2 | C3 | A3 | B3 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Cumulative dollars | 100 | 250 | 450 | 700 | 1,000 | 1,400 | 1,900 | 2,500 | 3,200 |

- **Budget of $1,000.** Buy five tons with allocation (2, 1, 2). The sixth ton would require another $400.
- **Target of six tons.** Allocate (2, 2, 2) for $1,400. The equal quantities are incidental. The last tons cost $300, $400 and $250. Indivisibility explains why these need not coincide.

## Continuous measures

Let $a_i$ be tons removed and $C_i$ total cost in dollars. With zero initial cost,

$$
C_i(a_i)=\int_0^{a_i}MAC_i(x)\,dx.
$$

**Fixed target.** Minimize total cost subject to $a_A+a_B=\bar A$. For differentiable convex costs and an interior solution,

$$
\mathcal L=C_A(a_A)+C_B(a_B)+\lambda(\bar A-a_A-a_B)
$$

$$
MAC_A=MAC_B=\lambda.
$$

Moving a small quantity from a higher-cost source to a lower-cost one saves their marginal cost difference times that quantity. At an interior optimum this saving vanishes. The multiplier measures the cost of tightening the target by one additional ton at the margin.

With $MAC_A=2a_A$, $MAC_B=3a_B$ and a ten-ton target, solve $2a_A=3a_B$ together with $a_A+a_B=10$. The solution is (6, 4). Cost is $6^2+1.5(4^2)=60$, compared with 62.50 under an equal split.

**Fixed budget.** Maximize $a_A+a_B$ subject to $C_A+C_B\le B$. When the budget binds and both sources can expand abatement at positive marginal cost, the next dollar should buy the same additional tons at each source.

| Inputs | Integrated budget constraint | Allocation in tons | Spending by source | Total tons |
| --- | --- | --- | --- | --- |
| $MAC_A=2a_A$, $MAC_B=4a_B$, budget $300 | $a_A^2+2a_B^2=300$ | $(10\sqrt{2},5\sqrt{2})$ | $200 and $100 | 21.21 |
| $MAC_A=4a_A$, $MAC_B=2a_B$, budget $600 | $2a_A^2+a_B^2=600$ | $(10,20)$ | $200 and $400 | 30 |

**Unit check.** A constraint in dollars adds total costs. A constraint in tons adds reductions. A price per ton can be compared directly with marginal cost. If a source has reached its technical limit, equalize marginal costs only among sources still able to adjust.

**Policy implication.** At a uniform price of $12 per ton, the first continuous example delivers six and four tons if all avoided tons save the fee. Exempting A leaves only B’s four tons under the assumed costs and no other incentives. To achieve ten tons through B alone would cost $150 if feasible, versus $60 across both. A coverage threshold may save administrative resources, so the $90 difference alone cannot establish the best threshold.
