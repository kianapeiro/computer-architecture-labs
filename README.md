# Computer Architecture — Lab Reports (VHDL)

Lab reports and VHDL code from the *Computer Architecture & Lab* course at **Amirkabir University of Technology** (Computer Engineering), developed with Xilinx ISE and simulated in ISim.

The labs build up the components of a **basic computer** step by step:

- `report01` … `report10` — individual components: registers, ALU slices, buses, memory access, instruction fetch/decode stages
- `report11` — integration: `ALU.vhd`, `CU.vhd` (control unit), `RAM.vhd`/`ROM.vhd`/`RAM128x8.vhd`, `Register.vhd`/`Register_Block.vhd`, `D_FF.vhd`, `Timer.vhd`, plus testbenches (`tb_ALU.vhd`, `tb_CU.vhd`, `tb_Timer.vhd`)

Each `reportN/` folder contains the VHDL sources and the lab report PDF (`ca_report_N.pdf`).

> Simulator build artifacts (ISim work folders, project files) are intentionally not included — only the synthesizable sources and reports.
