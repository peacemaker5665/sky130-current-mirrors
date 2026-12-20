# SKY130 CMOS Current Mirrors — Design and Characterization

## 1. Project Overview

This project explores the design, simulation, and characterization of CMOS current mirrors using the open-source SKY130 PDK.

Five current mirror configurations were investigated to understand current matching, channel-length modulation, transistor sizing, output compliance, and output resistance.

### Tools Used
- Xschem — Schematic design
- Ngspice — Circuit simulation
- SKY130 PDK — CMOS transistor models
- IIC-OSIC-TOOLS — Design environment

**Simulation conditions:** TT process corner, 1.8 V supply, 20 µA reference current.

## 2. Objectives

- Design NMOS and PMOS current mirrors.
- Investigate current matching accuracy.
- Study the influence of channel length.
- Demonstrate current scaling using transistor sizing and parallel unit devices.
- Measure output resistance and voltage compliance.
- Evaluate the advantages and limitations of cascode current mirrors.

## 3. Basic NMOS Current Mirror

**Device parameters:** W = 2 µm, L = 0.15 µm.

The reference transistor is diode-connected, establishing a common gate voltage for the two matched NMOS transistors.

For ideal saturation operation:

\[
\frac{I_{OUT}}{I_{REF}} \approx \frac{(W/L)_2}{(W/L)_1}
\]

### Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 21.92069 µA |
| Current error at 0.9 V | +9.60% |
| Output resistance | 67.46 kΩ |
| ±5% accuracy range | 0.7029–0.8378 V |

### Simulation Graphs

![Basic NMOS output current](plots/nmos_basic/output_current.svg)

![Basic NMOS current error](plots/nmos_basic/current_error.svg)

**Observation:** Minimum-length transistors exhibit significant current variation with output voltage due to finite output resistance and short-channel effects.

## 4. Long-Channel NMOS Current Mirror

**Device parameters:** W = 8 µm, L = 0.6 µm.

The transistor dimensions were increased while preserving the original W/L ratio.

### Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Current matching voltage | 0.696535 V |
| Output resistance | 431.27 kΩ |
| ±5% accuracy range | 0.3473–1.1862 V |

### Simulation Graphs

![Long-channel NMOS output current](plots/nmos_long/output_current.svg)

![Long-channel NMOS current error](plots/nmos_long/current_error.svg)

**Observation:** Increasing channel length improved output resistance by approximately 6.39 times and expanded the ±5% accuracy range by approximately 6.22 times.

## 5. Current Scaling

Current scaling was examined using two approaches.

### Method 1 — Increasing transistor width

M1: W = 8 µm, L = 0.6 µm

M2: W = 16 µm, L = 0.6 µm

The ideal current ratio is 2:1.

**Simulated ratio: 2.38512**

Scaling error: approximately +19.26%.

![Current scaling ratio](plots/nmos_scaled/current_ratio.svg)

### Method 2 — Parallel identical transistors

Two identical output transistors, each with W = 8 µm and L = 0.6 µm, were connected in parallel.

**Simulated current ratio: approximately 2:1.**

Using four equivalent unit devices produced a ratio of approximately 4:1.

**Observation:** Parallel identical unit transistors provided more accurate nominal current scaling in this experiment than doubling the device width.

These are nominal schematic-level results and do not include random fabrication mismatch.

## 6. PMOS Current Mirror

**Device parameters:** W = 8 µm, L = 0.6 µm.

Unlike an NMOS current mirror, a PMOS mirror sources current from the positive supply.

### Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 19.6818 µA |
| Current error at 0.9 V | −1.59% |
| Output resistance at 0.9 V | 77.38 kΩ |
| ±5% accuracy range | 0–1.339 V |

### Simulation Graphs

![PMOS output current](plots/pmos/output_current.svg)

![PMOS current error](plots/pmos/current_error.svg)

**Observation:** The PMOS mirror supplies approximately constant current over its usable output voltage range. As the output approaches VDD, the available source-drain voltage decreases and current regulation is lost.

## 7. Cascode NMOS Current Mirror

**Device parameters:** Four NMOS transistors, each with W = 8 µm and L = 0.6 µm.

The cascode mirror uses two stacked devices in each branch. The additional output transistor helps reduce variations in the lower transistor's drain-source voltage.

### Results

| Parameter | Value |
|---|---:|
| Reference current | 20 µA |
| Output current at 0.9 V | 19.9862 µA |
| Current error at 0.9 V | −0.069% |
| Theoretical output resistance | ≈16.9 MΩ |
| Simulated output resistance | 16.87 MΩ |
| Minimum voltage for −5% error | 0.3586 V |
| Error at 1.799 V | +0.0174% |

### Simulation Graphs

![Cascode NMOS output current](plots/cascode/output_current.svg)

![Cascode NMOS current error](plots/cascode/current_error.svg)

The cascode mirror increased output resistance by approximately **39.1 times** compared with the basic long-channel mirror.

**Observation:** Cascoding greatly improves current stability but requires additional voltage headroom. The measured ±5% accuracy range should not be confused with the range in which every transistor remains in saturation.

## 8. Performance Comparison

| Design | Output Resistance |
|---|---:|
| Basic NMOS (L = 0.15 µm) | 67.46 kΩ |
| Long-channel NMOS (L = 0.6 µm) | 431.27 kΩ |
| PMOS mirror | 77.38 kΩ |
| Cascode NMOS | 16.87 MΩ |

Output resistances were evaluated at the operating points specified in the individual experiments and are not all directly comparable under identical terminal bias conditions.

## 9. Key Learnings

1. Ideal current mirroring assumes matched device characteristics and suitable saturation-region operation.
2. Channel-length modulation introduces systematic current errors when drain-source voltages differ.
3. Increasing channel length can substantially improve current-source output resistance.
4. Using parallel identical unit devices enables accurate nominal current scaling.
5. NMOS mirrors sink current, while PMOS mirrors source current.
6. Cascode structures significantly improve output resistance at the expense of voltage headroom.
7. Current accuracy and transistor saturation are distinct operating criteria.

## 10. Reproducing the Simulations

All circuits were simulated using SKY130 at the TT process corner.

Open the desired schematic in Xschem, generate the Ngspice netlist, launch Ngspice, and execute the corresponding command script from the `simulations/` directory.

For example:

```spice
source /foss/designs/current_mirror/simulations/nmos_basic_commands.txt
```

The provided command scripts generate SVG plots for each design.

## 11. Conclusion

This project demonstrated how transistor geometry, biasing, and circuit topology influence current mirror performance.

Increasing MOSFET channel length improved current matching and output resistance. Parallel unit transistors enabled predictable current scaling, while the cascode mirror achieved substantially higher output resistance.

These concepts form the foundation for bias networks, active loads, differential amplifiers, and CMOS comparator design.

**Note:** All results are schematic-level SKY130 simulations at the typical process corner. They do not represent fabricated silicon measurements.
