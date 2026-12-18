# Who pays for methane, and what changes when they do?

[Chapter overview](README.md) · [Cost minimization exercises](Abatement_Exercises.md) · [Baseline](../03-Baseline/)

EPA-430/R-24-007, November 2024, §§2.1–2.9. The policy details below follow the historical analysis. All numerical examples outside the cited EPA results are illustrative.

## 1. Three decisions before calculating a bill

**Reporting.** The general Greenhouse Gas Reporting Program threshold discussed on p. 2-3 is at least 25,000 metric tons of CO₂ equivalent per year across applicable source categories. CO₂e combines gases using warming potentials.

**Applicability.** For this analysis, a facility must lie in one of nine covered Subpart W segments and report more than 25,000 metric tons CO₂e under Subpart W. Natural gas distribution is the tenth reporting segment and falls outside the charge. A facility exactly at 25,000 can therefore have a reporting duty without crossing the WEC cutoff.

**Liability.** Calculate methane above the facility’s intensity threshold, then account for applicable exemptions and permitted netting. The owner or operator responsible for one or more applicable facilities is the obligated party. The charge is denominated in dollars per metric ton of methane. Applying the rate directly to tons of CO₂e would mix units.

| Production facility | Subpart W t CO₂e | Methane intensity | Outcome before netting and exemptions |
| --- | ---: | ---: | --- |
| A | 24,000 | 0.50% | Below the applicability cutoff |
| B | 30,000 | 0.15% | Covered, with no excess methane |
| C | 35,000 | 0.30% | Covered, with methane above 0.20% |

The ratio $E/Q$ measures intensity. Total methane equals intensity times throughput. A small operation can have a higher ratio and still release less methane. Total Subpart W CO₂e can also include other gases.

## 2. Why the denominator matters

[Table 2-1](Table_2-1.csv) groups thresholds by segment. Production uses 0.20% of gas sent to sale, with an oil-based alternative when no gas goes to sale. Gathering, processing and LNG segments use 0.05%. Transmission and underground storage use 0.11%. In the CSV, 0.20 denotes a percentage, so divide by 100 before multiplying.

For an applicable gas facility, let $E$ denote methane released, $Q$ the relevant throughput on a compatible mass basis, $\alpha$ the intensity cutoff and $t$ the charge per ton. The 2024 RIA uses nominal rates of $900 in 2024, $1,200 in 2025 and $1,500 from 2026. Congress specified the schedule. The analysis separately values climate damages.

$$
T=t\max(0,E-\alpha Q)
$$

Consider a producer with $Q=100{,}000$, $E=300$, $\alpha=0.002$ and $t=1{,}500$. The threshold is 200 tons. Compare two ways of eliminating 30 tons of methane.

| Decision | Throughput | Methane | Threshold | Bill | Saving |
| --- | ---: | ---: | ---: | ---: | ---: |
| Initial operation | 100,000 | 300 | 200 | $150,000 | — |
| Repair a leak | 100,000 | 270 | 200 | $105,000 | $45,000 |
| Cut production by 10% at constant intensity | 90,000 | 270 | 180 | $135,000 | $15,000 |

The production cut also removes 20 tons of allowance. Only 10 of the 30 avoided tons reduce the bill. A uniform charge from the first ton would save $45,000 under either response.

Above the threshold, $T=tE-t\alpha Q$. The second term acts like an implicit output subsidy when sales move with production. A fixed rebate independent of current choices would leave the marginal incentive to cut production intact. Below the threshold, further abatement saves no additional fee for an isolated facility. Exactly at the threshold, the incentive differs by direction.

## 3. Why firms repair some leaks voluntarily

Natural gas has resale value. Let $C$ be the engineering cost of avoiding one ton, $R$ the value of recovered gas and $D$ the avoided climate damage. Suppose the entire ton would otherwise incur the charge and recovered gas has the same private and social value.

| Decision maker | Adopt when | With C = 1,800, R = 400, t = 1,500 and D = 2,000 |
| --- | --- | --- |
| Firm without WEC | $C<R$ | No |
| Firm facing WEC | $C<R+t$ | Yes, private gain of $100 |
| Social planner | $C<R+D$ | Yes, social gain of $600 |

Net marginal abatement cost is $1,400 per ton. Subtract recovered gas revenue only once. A negative net cost suggests a private saving, though information or financing barriers can delay adoption. A fee below marginal damage can leave some socially worthwhile repairs unprofitable. Comparing aggregate payments and aggregate damages alone cannot establish the marginal incentive for every firm.

A marginal abatement cost curve ranks feasible measures by net cost per ton. A step’s width represents available tons and its area measures cost. EPA updates technology performance and cost estimates using the best system of emission reduction (BSER). The [exercises](Abatement_Exercises.md) show how to use this curve under a budget constraint.

## 4. Interactions with other rules

- **Reporting revisions** change measured emissions. With the same physical release, a change from 700 to 950 reported tons against an 800-ton threshold raises the illustrative bill from zero to $225,000 at $1,500 per ton. The reporting change alone avoids no climate damage.
- **NSPS/EG standards** put some repairs in the no-WEC baseline. Bringing a 100-ton annual repair forward from 2029 to 2025 adds four years of reductions, or 400 tons, if the two paths coincide thereafter.
- **Compliance exemption** changes liability. The proposal assumed availability in 2027. The final RIA assumes eligibility from 2029 for all relevant facilities in segments subject to the standards. The rule analyzed evaluates implementation state by state. EPA lacked the data to forecast individual dates and noncompliance. Full compliance allows residual emissions.
- **Netting** shifts incentives across eligible facilities. For two qualifying facilities with signed excesses of +100 and −50 tons, full pooling cuts the bill from $150,000 to $75,000 at $1,500 per ton. The final analysis allows broader parent-level netting. Actual eligibility restrictions matter. The owner may move repairs to a cheaper site, while the smaller combined obligation can reduce overall pressure to abate.

## 5. Counting costs without double counting

An operator treats the fee as a private cost. EPA includes it alongside mitigation costs when modeling changes in output and prices in the oil and gas partial equilibrium model. For society, the operator’s payment offsets government receipts. Record the resource costs and energy market surplus loss separately.

| Accounting convention | Benefits | Costs | Net benefits | BCR |
| --- | ---: | ---: | ---: | ---: |
| Report transfers separately, as EPA does | $5,000 | $1,500 | $3,500 | 3.33 |
| Add $2,000 to both sides | $7,000 | $3,500 | $3,500 | 2.00 |

A symmetric transfer leaves net benefits unchanged and pulls the benefit-cost ratio toward one. Distribution still matters. The burden on small operators can be substantial even when transfers cancel.

EPA estimates about $1.7 million annually over three years for calculation, reporting and recordkeeping outside the RIA totals (p. 2-9). These activities use real resources. Check for overlap and align dollar years before adding them. Unpriced benefits from lower VOC and hazardous air pollutant emissions work in the opposite direction. The combined bias is uncertain.

## 6. Two research questions

**Could the cutoff support regression discontinuity?** First check whether observations exist just below 25,000. Look for sorting, simultaneous reporting rules and changes in measurement. Current emissions can themselves respond to the fee. Eligibility may change at the cutoff even when payment does not. A discontinuity in payments would still require a credible exclusion restriction to identify their effect.

**Could state timing support staggered difference-in-differences?** Exemption and stricter standards may arrive together. Compare pre-trends, investigate endogenous timing and distinguish joint policy effects from the effect of removing the fee alone. EPA’s uniform 2029 assumption cannot supply observed state variation.

[Continue to Chapter 3](../03-Baseline/)
