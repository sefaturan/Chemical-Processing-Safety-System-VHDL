# Chemical Safety Control Circuit (VHDL)

This project features a VHDL implementation of a safety control circuit designed for a chemical processing unit. The system processes data from temperature, pressure, and liquid level sensors to control **Alarm** and **Valve** outputs.

## 📌 Project Overview
The system consists of 4 inputs and 2 outputs:
- **Inputs:** - Temperature (T)
  - Pressure (P)
  - Liquid Level (L)
  - Manual Control (M)
- **Outputs:** - Alarm (A)
  - Valve (V)

## 🛠 Design Methodologies
The project is implemented using two different VHDL modeling techniques:
1. **Dataflow Modeling:** Designed by directly utilizing Boolean equations (Sum of Products - SOP).
2. **Structural Modeling:** Designed by defining and interconnecting basic logic gates (AND, OR, NOT) as components.

## 📂 Repository Content
* `ChemicalSafety_Dataflow.vhd`: Dataflow modeling source code.
* `ChemicalSafety_Structural.vhd`: Structural modeling source code.
* `ChemicalSafety_Dataflow_tb.vhd`: Testbench file prepared for design verification.
* `Gates/`: Directory containing basic logic gate designs (`inv_gate`, `and2_gate`, `or2_gate`).

## 🚀 Simulation & Verification
The design has been tested for all possible states in the truth table (0000 - 1111). The priority of the **Manual Override (M)** condition has been successfully verified through simulations.

---
*Developed as part of Digital Logic Design studies.*
