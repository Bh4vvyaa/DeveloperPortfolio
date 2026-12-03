# Linux workstation profile and binary representation

> Complete the hardware and operating-system values from your own Linux terminal. Do not use macOS output as Linux evidence. If you use a virtual machine, say that the values describe that VM.

## System profile

| Component | Specification |
|---|---|
| CPU model | TODO: record from `lscpu` (`Model name`) |
| CPU cores | TODO: record from `lscpu` (`CPU(s)`) |
| Total RAM | TODO: record from `free -h` |
| Available RAM | TODO: record from `free -h` (`available`) |
| Primary storage size | TODO: record from `lsblk` |
| Storage type | TODO: check `ROTA` in `lsblk -d -o NAME,SIZE,ROTA,TRAN,MODEL`; 0 means non-rotational flash/SSD, 1 means rotating HDD |
| Operating system | TODO: record Linux distribution from `/etc/os-release` |
| Kernel version | TODO: record from `uname -a` |

## Binary Number Representation

### Convert decimal 75 to binary

Divide by 2 repeatedly and read the remainders from bottom to top:

| Division | Remainder |
|---|---:|
| 75 ÷ 2 = 37 | 1 |
| 37 ÷ 2 = 18 | 1 |
| 18 ÷ 2 = 9 | 0 |
| 9 ÷ 2 = 4 | 1 |
| 4 ÷ 2 = 2 | 0 |
| 2 ÷ 2 = 1 | 0 |
| 1 ÷ 2 = 0 | 1 |

Reading the remainders upward gives **75₁₀ = 1001011₂**.

### Convert binary 110101 to decimal

Multiply each digit by its power-of-two place value, starting at the right with 2⁰:

`110101₂ = (1×2⁵) + (1×2⁴) + (0×2³) + (1×2²) + (0×2¹) + (1×2⁰)`  
`= 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀`

### Why computers use binary

Computers use binary because electronic circuits can reliably represent two distinct states, such as low and high voltage, as 0 and 1.
