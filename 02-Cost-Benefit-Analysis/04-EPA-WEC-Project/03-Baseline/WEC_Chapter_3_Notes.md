# What would emissions have been without the WEC?

[Chapter overview](README.md) · [Worked experiments](Baseline_Experiments.md) · [Chapter 2](../02-Background-and-Overview/)

EPA-430/R-24-007, November 2024, §§3.1–3.1.4. Page references use the report’s printed numbering.

## 1. Compare two paths in the same year

The **base year** is 2022, the latest reporting year available for the final analysis. The **baseline** projects emissions and throughput through 2035 in a world without the Waste Emissions Charge. It retains the expected effects of the 2024 oil and gas standards. The policy path adds the charge.

$$
A_t^{WEC}=E_t^{without\ WEC}-E_t^{with\ WEC}
$$

Suppose a facility reported 1,000 tons in 2022. In 2027 it would release 800 tons under existing rules and 600 with the charge. The historical decline is 400 tons. Only 200 tons separate the two 2027 paths. The other 200 would have disappeared anyway.

**The connection to finance.** An investment appraisal compares cash flows with and without a project. A policy appraisal compares welfare with and without a rule. Both require a credible alternative. A marginal calculation asks the narrower question of what one more unit changes. Here EPA models the unobserved path, so the result depends on projection assumptions.

EPA explicitly includes NSPS/EG to prevent double counting. It does not separately model the Bureau of Land Management waste prevention rule or state policies. If they would induce the same repairs, excluding them may overstate what the WEC adds. The direction depends on how both paths change.

## 2. Start with the right population

[Table 3-1](Table_3-1.csv) summarizes reported methane across nine segments, excluding natural gas distribution. Its 23 printed rows sum to about 2.132 million metric tons in 2022. Further screening determines which facilities and tons face a charge.

| Calculation from printed rows | Metric tons CH₄ | Share |
| --- | ---: | ---: |
| Intermittent-bleed pneumatic devices | 822,000 | 38.6% |
| All three pneumatic device rows | 916,000 | 43.0% |
| First three rows combined | 1,357,000 | 63.7% |

These groups overlap. The intermittent-bleed row belongs to both broader groups. High aggregate emissions may reflect many units, a high emission rate per unit, or both. A ranking by emissions cannot establish which technology saves the next ton most cheaply.

For a source with eligible emissions $E_j$ and removal efficiency $\eta_j$, a simple technical potential is $E_j\eta_j$. Adoption depends on control costs, recovered product value, eligibility and the avoided fee. A source already controlled under another rule may offer little additional potential.

## 3. How reported emissions are constructed

Page 3-3 describes five approaches. Facilities may measure emissions directly, combine measurements with engineering calculations, use engineering calculations alone, apply factors to detected leakers, or multiply equipment counts by population-average factors.

For example, 1,000 devices at 0.5 tons per device yield 500 tons. A separate method could find 100 leaking devices at five tons per leaker. Applying the leaker factor to all 1,000 devices would overstate emissions tenfold.

The baseline retains 2022 methods and factors. Most revised reporting requirements apply from reporting year 2025, with some methods optional earlier. A change in estimated emissions can reflect better detection even when physical releases are unchanged. This matters particularly near a threshold.

## 4. Estimating confidential throughput

Facility throughput was confidential in natural gas processing and transmission compression for 2022. EPA allocates aggregate throughput using each facility’s share of combustion CO₂ reported under Subpart A. In a given allocation group,

$$
\widehat Q_i=Q_{total}\frac{CO_{2,i}^{comb}}{\sum_j CO_{2,j}^{comb}}.
$$

This preserves the total mechanically. It approximates facility shares well when combustion CO₂ per unit of throughput is similar. An energy-efficient facility may receive too little estimated throughput, lowering its modeled allowance. The [two-facility example](Baseline_Experiments.md) shows why equal and opposite errors can change total projected fees.

The same issue arises when using nighttime lights to study cyclone recovery. Electricity access and sector composition can change how radiance relates to economic activity. A useful diagnostic compares results across groups where the proxy relationship may differ.

## 5. Project emissions and throughput separately

| Quantity | Starting point | Projection input |
| --- | --- | --- |
| Emissions covered by NSPS/EG projections | 2022 Subpart W source and equipment data | Trends from the 2024 final NSPS/EG RIA |
| Other reported sources | 2022 reported emissions | Simplified assumptions based on projected natural gas activity |
| Throughput | Reported or imputed facility throughput | AEO 2023 natural gas production trend |

The 2023 Annual Energy Outlook projects approximately 13% cumulative growth in crude oil and lease condensate and 2% in dry natural gas from 2022 to 2030. Treating these as annual rates would compound the growth incorrectly.

The standards analysis draws on the greenhouse gas inventory, EPA industry data, Enverus well and production information, and EIA forecasts. Retirement and construction rates change the mix of sites. A simple stock identity is $N_t=(1-\delta)N_{t-1}+I_t$. Modified sites can change regulatory categories without increasing the number of sites. Control status, vintage and site type help determine feasible repairs.

**Representativeness.** Reporting operations tend to be larger. Applying industry-wide trends assumes similar changes among reporters. A useful stress test varies adoption speeds for larger facilities. The underlying standards analysis also leaves the super-emitter response program unquantified.

## 6. Read the break in Table 3-2

[Table 3-2](Table_3-2.csv) projects 2.1 million tons annually in 2024–25, 2.0 million in 2026–27, 730,000 in 2028–31 and 740,000 in 2032–35. The modest later increase reflects production growth. Repeated rounded values need not imply identical underlying emissions.

- **2028, p. 3-5, footnote 19.** The standards analysis places all existing-source EG OOOOc reductions in 2028 to represent an anticipated 2027–29 phase-in. New and modified source standards contribute more gradually. The printed 2027–28 decline is 1.27 million tons, or about 63.5%.
- **2029, p. 2-6, footnote 7.** The WEC analysis assumes all facilities in the relevant regulated segments qualify for the compliance exemption. This affects payment eligibility. Neither the assumption nor the exemption implies zero emissions.

**Cross-check against [Table 1-3](../01-Executive-Summary/Table_1-3.csv).** In 2028, 730 kt is the broad reporting baseline. Of this, 77 kt is chargeable before WEC-induced behavior. Direct mitigation of 42 kt and a market adjustment rounded to 0.0 kt leave 35 kt chargeable. Subtracting 35 from 730 would mix scopes and incorrectly count excluded emissions as abatement.

**Research question.** How much of the time profile of benefits survives a gradual phase-in? First vary the timing of physical controls, then the timing of exemption, then both together. Recompute both annual paths before discounting their difference.
