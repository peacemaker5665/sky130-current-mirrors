# SKY130 CMOS Current Mirrors — Design and Characterization

## 1. Project Overview

This project explores the design, simulation, and characterization of CMOS current mirrors using the open-source SKY130 PDK.

Five current mirror configurations were investigated to understand current matching, channel-length modulation, transistor sizing, output compliance voltage, and output resistance.

### Tools Used

- **Xschem** — Schematic design
- **Ngspice** — Circuit simulation
- **SKY130 PDK** — CMOS transistor models
- **IIC-OSIC-TOOLS** — Open-source analog IC design environment
- **Git and GitHub** — Version control and documentation

### Simulation Conditions

| Parameter | Value |
|---|---|
| Process technology | SKY130 |
| Process corner | TT |
| Supply voltage | 1.8 V |
| Reference current | 20 µA |
| Analysis | DC operating point and DC sweep |

## 2. Objectives

- Design basic NMOS and PMOS current mirrors.
- Investigate current matching accuracy.
- Study the effect of channel length on output resistance.
- Demonstrate current scaling using transistor sizing and parallel unit transistors.
- Measure output compliance voltage and usable voltage range.
- Investigate the advantages and limitations of cascode current mirrors.
- Compare theoretical predictions with SKY130 simulation results.

## 3. Basic NMOS Current Mirror

### Design Parameters

| Parameter | Value |
|---|---|
| M1 and M2 width | 2 µm |
| M1 and M2 length | 0.15 µm |
| W/L ratio | 13.33 |
| Reference current | 20 µA |

The reference transistor M1 is diode-connected, establishing a common gate voltage for both transistors.

For matched MOSFETs operating in saturation, neglecting channel-length modulation and other nonidealities:

$$
\frac{I_{OUT}}{I_{REF}} \approx \frac{(W/L)_2}{(W/L)_1}
$$

For identical transistor dimensions:

$$
I_{OUT} \approx I_{REF}
$$

### Simulation Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 21.92069 µA |
| Current error at 0.9 V | +9.60% |
| Output resistance | 67.46 kΩ |
| Minimum voltage for ±5% accuracy | 0.702917 V |
| Maximum voltage for ±5% accuracy | 0.837840 V |
| Usable voltage range | 134.923 mV |

The current matching error is calculated as:

$$
\text{Error (\%)} = \frac{I_{OUT}-I_{REF}}{I_{REF}}\times100
$$

### Simulation Graphs

![Basic NMOS output current](plots/nmos_basic/output_current.svg)

![Basic NMOS current error](plots/nmos_basic/current_error.svg)

### Observations

The minimum-length NMOS current mirror exhibits significant output current variation with drain voltage.

This is primarily associated with finite output resistance and short-channel effects.

The output current increases as the drain-source voltage increases, resulting in substantial current matching error.

## 4. Long-Channel NMOS Current Mirror

### Design Parameters

| Parameter | Basic NMOS | Long-channel NMOS |
|---|---:|---:|
| Width | 2 µm | 8 µm |
| Length | 0.15 µm | 0.6 µm |
| W/L ratio | 13.33 | 13.33 |
| Reference current | 20 µA | 20 µA |

The transistor width and length were increased by a factor of four while maintaining the same W/L ratio.

Increasing the channel length reduces the effects of channel-length modulation and generally improves output resistance.

The small-signal output resistance is:

$$
r_o = \frac{1}{g_{ds}}
$$

Using the simplified channel-length modulation model:

$$
r_o \approx \frac{1}{\lambda I_D}
$$

### Simulation Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Current matching voltage | 0.696535 V |
| Output resistance | 431.27 kΩ |
| Minimum voltage for ±5% accuracy | 0.347309 V |
| Maximum voltage for ±5% accuracy | 1.18619 V |
| Usable voltage range | 838.88 mV |
| Output current near 1.8 V | 22.0834 µA |

### Simulation Graphs

![Long-channel NMOS output current](plots/nmos_long/output_current.svg)

![Long-channel NMOS current error](plots/nmos_long/current_error.svg)

### Comparison with Basic NMOS Mirror

| Parameter | Basic NMOS | Long-channel NMOS |
|---|---:|---:|
| Output resistance | 67.46 kΩ | 431.27 kΩ |
| Usable voltage range | 134.92 mV | 838.88 mV |

Increasing the channel length improved:

- Output resistance by approximately **6.39 times**.
- Usable voltage range by approximately **6.22 times**.

### Observations

The long-channel current mirror produces a flatter output current characteristic, demonstrating improved current regulation.

However, increasing the device dimensions also increases transistor area and parasitic capacitances.

## 5. Current Scaling

Current scaling was investigated using two methods.

### Method 1 — Increasing Transistor Width

| Parameter | M1 | M2 |
|---|---:|---:|
| Width | 8 µm | 16 µm |
| Length | 0.6 µm | 0.6 µm |
| W/L ratio | 13.33 | 26.67 |

The theoretical current ratio is:

$$
\frac{I_{OUT}}{I_{REF}} \approx 2
$$

At the reference matching voltage, the simulated current ratio was:

$$
\frac{I_{OUT}}{I_{REF}} = 2.38512
$$

This corresponds to an output current of approximately 47.7024 µA for a 20 µA reference current.

The scaling error relative to the ideal 2:1 ratio was approximately **19.26%**.

![NMOS current scaling ratio](plots/nmos_scaled/current_ratio.svg)

### Method 2 — Parallel Identical Transistors

Instead of increasing the width of a single transistor, identical unit transistors were connected in parallel.

Each unit transistor had:

- Width = 8 µm
- Length = 0.6 µm
- Multiplicity = 1

Two identical output transistors produced a simulated current ratio of approximately **2:1** at the matching voltage.

Four equivalent output units produced a ratio of approximately **4:1**.

### Observations

Parallel unit transistors provided more accurate nominal current scaling than simply doubling the transistor width in this particular simulation.

Realistic transistor models account for geometry-dependent effects that are neglected in the ideal square-law model.

Using identical unit devices is also useful in physical layout because it allows transistor matching techniques such as common-centroid arrangements and interdigitation.

These simulations demonstrate nominal scaling behaviour. Random fabrication mismatch was not evaluated.

## 6. PMOS Current Mirror

### Design Parameters

| Parameter | Value |
|---|---|
| M1 and M2 width | 8 µm |
| M1 and M2 length | 0.6 µm |
| Reference current | 20 µA |
| Supply voltage | 1.8 V |

Unlike NMOS current mirrors, which sink current toward ground, PMOS current mirrors source current from the positive supply.

The PMOS saturation condition can be expressed as:

$$
V_{SD} \geq |V_{DSAT}|
$$

Since:

$$
V_{SD}=V_{DD}-V_{OUT}
$$

The approximate output voltage requirement is:

$$
V_{OUT}\leq V_{DD}-|V_{DSAT}|
$$

### Simulation Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 19.6818 µA |
| Current error at 0.9 V | −1.59% |
| Output resistance at 0.9 V | 77.38 kΩ |
| Minimum voltage for ±5% accuracy | 0 V |
| Maximum voltage for ±5% accuracy | 1.339 V |
| Usable accuracy range | 1.339 V |

### Simulation Graphs

![PMOS output current](plots/pmos/output_current.svg)

![PMOS current error](plots/pmos/current_error.svg)

### Observations

The PMOS current mirror maintains approximately constant current over a significant output voltage range.

As the output voltage approaches VDD, the available source-drain voltage decreases.

Eventually, the output transistor enters the triode region, and current regulation is lost.

The PMOS current mirror is particularly useful for implementing active loads and bias circuits in analog amplifiers.

## 7. Cascode NMOS Current Mirror

### Design Parameters

The cascode current mirror uses four NMOS transistors.

| Parameter | Value |
|---|---|
| Number of transistors | 4 |
| Transistor width | 8 µm |
| Transistor length | 0.6 µm |
| Reference current | 20 µA |
| Supply voltage | 1.8 V |

The additional cascode transistors reduce variations in the drain-source voltage of the mirroring transistors.

This improves output resistance and current regulation.

### Theoretical Output Resistance

For a simple cascode output branch, an approximate small-signal expression is:

$$
R_{OUT}\approx r_{o2}+r_{o4}+(g_{m4}+g_{mb4})r_{o2}r_{o4}
$$

Here:

- \(r_{o2}\) is the output resistance of the lower transistor.
- \(r_{o4}\) is the output resistance of the upper cascode transistor.
- \(g_{m4}\) is the cascode transistor transconductance.
- \(g_{mb4}\) is its body transconductance.

Under simplified conditions with comparable transistor output resistances and large intrinsic gain:

$$
R_{OUT}\approx g_mr_o^2
$$

### Simulation Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 19.9862 µA |
| Current error at 0.9 V | −0.069% |
| Theoretical output resistance | ≈16.9 MΩ |
| Simulated output resistance | 16.87 MΩ |
| Minimum voltage for −5% error | 0.358591 V |
| Current at 1.799 V | 20.0035 µA |
| Error at 1.799 V | +0.0174% |
| Usable ±5% accuracy range | ≈1.441 V |

### Simulation Graphs

![Cascode NMOS output current](plots/cascode/output_current.svg)

![Cascode NMOS current error](plots/cascode/current_error.svg)

### Output Resistance Improvement

| Configuration | Output resistance |
|---|---:|
| Basic long-channel NMOS mirror | 431.27 kΩ |
| Cascode NMOS mirror | 16.87 MΩ |

The cascode design increased output resistance by approximately **39.1 times**.

### Voltage Headroom Trade-Off

The cascode mirror uses two stacked output transistors.

For both to remain in saturation:

$$
V_{DS2}\geq V_{DSAT2}
$$

$$
V_{DS4}\geq V_{DSAT4}
$$

Since:

$$
V_{OUT}=V_{DS2}+V_{DS4}
$$

A necessary condition for both transistors to remain in saturation is:

$$
V_{OUT}\geq V_{DSAT2}+V_{DSAT4}
$$

The actual compliance voltage depends on the circuit's bias conditions.

The measured ±5% current accuracy boundary does not necessarily correspond to the voltage at which both transistors enter saturation.

### Observations

Cascoding substantially improves output current stability and output resistance.

However, stacking transistors increases voltage headroom requirements and reduces the available output voltage swing.

## 8. Overall Performance Comparison

| Configuration | Output Resistance | ±5% Accuracy Range |
|---|---:|---:|
| Basic NMOS (L = 0.15 µm) | 67.46 kΩ | 0.135 V |
| Long NMOS (L = 0.6 µm) | 431.27 kΩ | 0.839 V |
| PMOS mirror | 77.38 kΩ | 1.339 V |
| Cascode NMOS | 16.87 MΩ | ≈1.441 V |

**Note:** Output resistance measurements were obtained at the operating points used in the respective experiments. They are not all directly comparable under identical bias conditions.

## 9. Key Learnings

1. Current mirrors generate output currents based on a reference current and transistor dimensions.
2. Identical transistors do not necessarily produce identical currents when their drain-source voltages differ.
3. Channel-length modulation introduces systematic current matching errors.
4. Increasing channel length can improve output resistance and current stability.
5. Parallel identical unit transistors enable predictable nominal current scaling.
6. NMOS current mirrors sink current, while PMOS current mirrors source current.
7. Cascode mirrors significantly improve output resistance by reducing variations in internal transistor drain voltages.
8. Improved output resistance comes with additional voltage headroom requirements.
9. Current accuracy and saturation-region operation must be evaluated separately.

## 10. Reproducing the Simulations

The project uses the following SKY130 model statement:

```spice
.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
```

To reproduce a simulation:

1. Open the required schematic in Xschem.
2. Generate its Ngspice netlist.
3. Launch Ngspice using the Simulate option.
4. Execute the corresponding script from the `simulations` directory.

For example, the basic NMOS simulation script can be executed using:

```spice
source /foss/designs/current_mirror/simulations/nmos_basic_commands.txt
```

The command scripts use the Ngspice `*ng_script` format and export simulation graphs as SVG files.

### Project Structure

```text
current_mirror/
├── README.md
├── schematics/
│   ├── nmos_mirror.sch
│   ├── nmos_mirror_long.sch
│   ├── nmos_mirror_scaled.sch
│   ├── pmos_mirror.sch
│   └── nmos_cascode.sch
├── simulations/
│   ├── nmos_basic_commands.txt
│   ├── nmos_long_commands.txt
│   ├── nmos_scaled_commands.txt
│   ├── pmos_commands.txt
│   └── nmos_cascode_commands.txt
└── plots/
    ├── nmos_basic/
    ├── nmos_long/
    ├── nmos_scaled/
    ├── pmos/
    └── cascode/
```

Nine SVG simulation graphs are included across the five plot directories.

## 11. Conclusion

This project demonstrated how transistor geometry, biasing conditions, and circuit topology influence CMOS current mirror performance.

Increasing transistor channel length improved output resistance and current regulation, while parallel unit transistors provided accurate nominal current scaling.

The cascode NMOS current mirror achieved approximately 39 times higher output resistance than the basic long-channel mirror under the tested operating conditions.

These concepts provide a foundation for understanding bias circuits, active loads, differential amplifiers, and CMOS comparator design.

**Disclaimer:** All results were obtained from schematic-level SKY130 simulations at the TT process corner. They do not represent fabricated silicon measurements. Process variation, temperature variation, layout parasitics, and random mismatch were not comprehensively evaluated.
