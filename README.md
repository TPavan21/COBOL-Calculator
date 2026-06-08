# COBOL-Calculator
An interactive, menu-driven COBOL calculator program utilizing EVALUATE statements for control flow and structural conditional processing for zero-division exception handling
# IBM Mainframe COBOL: Menu-Driven Calculator

An enterprise-ready, structured COBOL batch and interactive utility that functions as a command-line arithmetic processor. This repository serves as a practical demonstration of legacy system migration logic, strict memory management, standard mainframe column alignments, and defensive programming exception structures.

---

## 🚀 Deep-Dive Architectural & Logic Features

### 1. Control Flow & The `EVALUATE` Verb
Unlike modern programming languages that rely heavily on `switch-case` blocks with explicit `break` commands, COBOL utilizes the highly efficient `EVALUATE` verb. 
* **Flat Evaluation Layers:** It establishes a clean execution matrix that eliminates deep structural nesting.
* **Fall-Through Control:** It automatically exits the block once a conditional criterion (`WHEN`) is met, drastically reducing CPU cycle overhead during branch predictions.

### 2. Precise Memory Management & Data Representation
In the Mainframe ecosystem, optimizing storage alignment prevents data truncation and expensive computational transformations.
* **Input Buffers (`PIC 9(4)`):** Allocates exactly 4 bytes of unsigned zonal decimal storage per input operand, limiting input thresholds cleanly between `0000` and `9999`.
* **Output Buffer (`PIC S9(8)`):** * The **`S` operational sign clause** forces the compiler to track signs using the high-order nibble of the final byte (EBCDIC signed representation), allowing the calculation to accurately output negative numbers (e.g., $10 - 50 = -40$).
  * The **`9(8)` precision clause** scales the output window up to 8 digits, completely mitigating memory overflow when multiplying two 4-digit upper boundary limits ($9999 \times 9999 = 99,980,001$).

### 3. Defensive Runtime Gates (Exception Handling)
A division-by-zero on an IBM Mainframe triggers a critical system abend (Abnormal End), which dumps core memory and crashes batch queues. This program implements a preventive validation gate:
```cobol
IF WS-NUMBER2 NOT = ZERO
   COMPUTE WS-RESULT = WS-NUMBER1 / WS-NUMBER2
ELSE
   DISPLAY "ERROR: DIVISION BY ZERO"
END-IF
