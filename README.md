# ⚡ 4-Bit Full Adder on Arty S7-50 (Verilog + UART)

**FPGA Project by Rajith Senaratna**  
Designed, implemented, and tested a 4-bit full adder system on the **Digilent Arty S7-50 (Spartan-7)** FPGA board using **Verilog HDL** and **Xilinx Vivado**.  
The design performs 4-bit binary addition and transmits results over **UART** to a serial terminal (PuTTY).

---

## 🧩 Highlights
- Fully hardware-tested Verilog design (no simulation-only code)
- Real-time UART output via USB serial interface  
- Clean modular design: `oneBitAdder.v`, `fourBitFullAdder.v`, `uart_tx.v`, and `top.v`
- Verified in Vivado with **0 DRC errors** and **timing met**
- Board: **Arty S7-50 (XC7S50-1CSGA324)**

---

## 🔧 Tools & Skills
Vivado 2025.1, Verilog HDL, UART Protocol, FPGA Pin Mapping, Timing Analysis, Hardware Debugging

---

# 🖥 Example UART Output
A=A 
B=0 
SUM=A 
CARRY=0
(More in results folder)

## 📷 Hardware Demo
[Arty S7-50 FPGA running 4-bit adder](results/A=1111nB=0001_Arty_s7_50.jpg)

---

# 📘 Summary
Compact, resource-efficient FPGA implementation demonstrating:
- Combinational logic design
- Modular Verilog structure
- FPGA-to-PC UART communication

---

# Author: Rajith Senaratna  
🎓 Computer Engineering @ UC Irvine  