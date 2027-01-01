# Traffic Light Chip: Verilog to GDS

A two-road traffic light with a button and reset, taken from Verilog to a chip layout using open-source tools.

![Chip layout](images/layout.png)

## How it works
| count | Road A | Road B | Clocks |
|---|---|---|---|
| 0 | green | red | 6 |
| 1 | yellow | red | 3 |
| 2 | red | green | 6 |
| 3 | red | yellow | 3 |

- `btn` jumps to count 2
- `rst` goes back to count 0
- `left` shows the clocks left

## Simulation
![Waveform](images/waveform.png)

## Gates
5 flip-flops and 29 logic gates (Yosys, before mapping to the factory's cells)

![Gates](images/gates.svg)

## Results (IHP SG13G2, 130 nm)
| Check | Result |
|---|---|
| Clock | 10 ns (100 MHz) |
| Worst setup slack | 5.41 ns |
| Worst hold slack | 0.12 ns |
| DRC / LVS / antenna errors | 0 / 0 / 0 |

This is the chip core only, without a pad ring.

## Tools
Vivado (simulation), Yosys, LibreLane
