# BPSK Bit Error Rate over an AWGN Channel (MATLAB)

A MATLAB simulation of BPSK transmission through a noisy channel. It measures the bit error rate (BER) for Eb/N0 from 0 to 8 dB and compares it with theory.

## System model

Bits → BPSK symbols → scale by A → add noise → threshold detector → count errors

Received value: **r = A·s + n**

- s: transmitted symbol, -1 or +1, equally likely
- A: signal amplitude
- n: Gaussian noise with mean 0 and variance 1

Decision rule: if r > 0, detect +1; otherwise detect -1.

## Key formulas

**Energy per bit.** Each symbol is ±A and carries one bit, so

Eb = A²

**Why N0 = 2.** N0 is the noise power spectral density counting only positive frequencies. Split over positive and negative frequencies, it is N0/2 on each side. After a unit-energy matched filter, the noise variance is

σ² = N0/2

MATLAB's `randn` produces noise with σ² = 1, so **N0 = 2**.

**Setting the amplitude.** Eb/N0 is given in decibels:

Eb/N0 (dB) = 10·log10(Eb/N0)

Solving for A:

A = √(N0 · 10^(Eb/N0 (dB) / 10))

**Theoretical BER.** When -1 is sent, an error occurs if n > A. When +1 is sent, an error occurs if n < -A. Both have the same probability, the tail area of the Gaussian:

BER = Q(A) = 0.5·erfc(A/√2)

Since A² = Eb and N0 = 2, this is the standard BPSK result:

BER = 0.5·erfc(√(Eb/N0))

## randn and rand

`randn` follows the standard normal distribution (mean 0, variance 1), which models Gaussian noise. `rand` is uniform between 0 and 1 and would not.

## Results

![BER vs Eb/N0](ber_plot.png)

1,000,000 bits were simulated.

| Eb/N0 (dB) | Simulated BER | Theoretical BER |
|---|---|---|
| 0 | 0.0782 | 0.0786 |
| 1 | 0.0559 | 0.0563 |
| 2 | 0.0372 | 0.0375 |
| 3 | 0.0226 | 0.0229 |
| 4 | 0.0124 | 0.0125 |
| 5 | 0.0059 | 0.0060 |
| 6 | 0.0024 | 0.0024 |
| 7 | 0.0007 | 0.0008 |
| 8 | 0.0002 | 0.0002 |

## Observations

- BER falls as Eb/N0 increases, and falls faster at higher values.
- Simulation and theory agree closely.
- At high Eb/N0 there are fewer errors, so the estimate has more relative variation.

## How to run

Run `bpsk_ber.m` in MATLAB or MATLAB Online. No additional toolbox is needed.

## Future work

- QPSK modulation
- Rayleigh fading channel
- OFDM
