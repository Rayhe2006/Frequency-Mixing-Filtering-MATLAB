# Frequency Mixing and Filtering in MATLAB

MATLAB scripts from a Signals and Systems lab at Toronto Metropolitan University (done with a lab partner). They show how the Fourier transform turns convolution into multiplication, and how multiplying by a carrier moves a spectrum, which is the idea behind a mixer.

## Part A: Fourier transform properties (`lab4_A.m`)

- **Convolution property:** convolving two 10-sample pulses in the time domain gives the same triangle as multiplying their FFTs and taking the inverse FFT.
- **Time scaling:** for pulse widths 5, 10 and 25, the spectrum peak at f = 0 equals the pulse width, and the first zero sits at f = 1/width. A wider pulse gives a narrower, taller spectrum.
- **Frequency shift:** multiplying by a complex exponential slides the spectrum to +f0 or -f0 (f0 = 1/6). Multiplying by a cosine gives two copies at plus and minus f0, each half as tall.

## Part B: speech up-conversion and down-conversion (`lab4_B.m`)

The channel only passes 2 to 6 kHz, but speech sits at 0 to 3.5 kHz.

1. **Coder:** lowpass the speech to 2 kHz, then multiply by a 4 kHz cosine to move it to 2 to 6 kHz.
2. **Channel:** a band-pass response that also creates an unwanted copy at 6 to 10 kHz.
3. **Decoder:** multiply by the same cosine to move it back, lowpass at 2 kHz, and multiply by 2 to undo the factor of 1/2.

The recovered speech matches the sent speech closely; only content above 2 kHz is lost, since it was removed so the signal fits the channel.

## Running it

`lab4_A.m` runs on its own. `lab4_B.m` needs the course-provided `Lab4_Data.mat` (the speech clip and filter responses) and the `MagSpect` helper, which are not included in this repository.
