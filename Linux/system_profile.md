# Linux workstation profile and binary representation

> Evidence environment: Ubuntu 26.04.1 LTS running in Docker Desktop on an Apple ARM Mac. These are container/VM values, not a physical Linux workstation specification. The container hides the exact CPU model and exposes a virtual disk; use a university Linux VM instead if your instructor expects physical host details.

## System profile

| Component | Specification |
|---|---|
| CPU model | Apple ARM64; exact model is not exposed (`lscpu` reports `-`) |
| CPU cores | 10 logical CPUs visible in the container (`lscpu`) |
| Total RAM | 7.7 GiB visible (`free -h`) |
| Available RAM | 7.1 GiB at capture time (`free -h`) |
| Primary storage size | 460.4 GiB virtual disk (`vda`, `lsblk`); not the Mac's physical drive size |
| Storage type | Virtual Virtio disk; `ROTA=1` is the virtual device report and does not establish the host drive type |
| Operating system | Ubuntu 26.04.1 LTS (`/etc/os-release`) |
| Kernel version | Linux 7.0.14-linuxkit, aarch64 (`uname -a`) |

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
