# BPSK Bit Error Rate over an AWGN Channel (MATLAB)

## What it does
Simulates a basic digital communication link:

1. Generates 100,000 random symbols (-1 or +1)
2. Scales them by a signal amplitude A (0 to 3)
3. Adds Gaussian noise with zero mean and unit variance
4. Detects each symbol using a threshold at 0
5. Calculates the bit error rate (BER) and compares it with theory

## Result
![BER vs signal amplitude](ber_plot.png)

The simulated BER closely follows the theoretical curve
BER = 0.5 * erfc(A / sqrt(2)).

| A | Simulated BER |
|---|---------------|
| 0 | 0.4989 |
| 1 | 0.1564 |
| 2 | 0.0226 |
| 3 | 0.0013 |

## Observations
- At A = 0 nothing is transmitted, so the receiver is only guessing and BER is about 0.5.
- As A increases, the noise is less likely to push a symbol across the threshold, so BER falls.
- At high A there are few errors, so the simulated estimate is less precise.

## How to run
Open `bpsk_ber.m` in MATLAB and run it. No additional toolbox is needed.

## Future work
- Rayleigh fading channel
- QPSK modulation
- Plotting BER against Eb/N0
