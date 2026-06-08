# ARM Assembly Array Operations (Search & Sorting)

## Project Overview

This project implements basic search and sorting operations on an integer array using **ARM Assembly language**. It is designed to reinforce low-level programming concepts such as memory addressing, conditional branching, and loop structures.

---

## Features

The program performs two main operations based on the value stored in register `R2`:

### 1. Search Operation
- Searches for a user-defined value in the array.
- The value to search is stored in `R0`.
- Each element is checked using a loop.
- Result:
  - If found → `R0 = 1`
  - If not found → `R0 = 0`

---

### 2. Sorting Operation (Counting Sort)
- Sorts the array in ascending order using the **Counting Sort algorithm**.
- Finds the maximum value in the array.
- Creates a frequency array to count occurrences of each number.
- Reconstructs the original array in sorted order using frequency data.

---

## Implementation Details

- Due to issues with `READWRITE` memory access, array elements were manually defined using `STR` instructions.
- The program demonstrates efficient use of registers and memory management in ARM architecture.

---

## Register Usage

- `R0` → Search value / result status
- `R1` → Base address of the array
- `R2` → Operation selector (1: search, 2: sort)
- `R10` → Base address of frequency array

---

## Labels Used

- `loop_bul`, `bulunduysa` → Search loop control
- `sirala`, `maxbul` → Sorting and max value detection
- `createArr`, `ArrLoop`, `IndexFill` → Frequency array creation
- `Sort`, `skip` → Sorted array reconstruction

---

## Author

- **Name:** Ali Enes GÜREL  
- **Student ID:** 2121221032  
- **Department:** Computer Engineering  
- **Course:** Computer Organization and Architecture

---

## 📎 Note

This project was developed for educational purposes to understand ARM Assembly programming, memory handling, and basic algorithm implementation at a low level.
