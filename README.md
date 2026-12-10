# Digital Communications – Modulation Project (Parts 1, 2, 3, 4)

Run `main.m` (MATLAB, no toolboxes needed). Plots are saved to `results/part1|part2|part3|part4`.
You can also run one part only: `runPart1`, `runPart2`, `runPart3`, `runPart4` (add the folders to the path first, as `main.m` does).
All parameters (bits, SNR range, frames, seeds ...) are in `config.m`.

## Structure
```
main.m                 runs everything
config.m               every parameter of the 3 parts
core/                  shared by all parts (one copy of everything)
  modulate / demodulate   BPSK, QPSK (Gray), QPSK_NonGray, 8PSK, 16QAM, BFSK  (all scaled to Eb = 1)
  bitsPerSymbol           bits per symbol of each scheme
  awgnNoise, rayleighChannel, transmit, equalize     channel + channel inversion
  simulateLink, sweepSnr, runSchemes                 BER/SER Monte-Carlo (steps a-g)
  berTheory               theory: BPSK/QPSK/8PSK/16QAM/BFSK, AWGN and Rayleigh
  plotBerAll, plotBerEach, schemeStyle, maskZeros, saveFig, berOf, channelName
part1_awgn/            runPart1, plotQpskGrayVsNonGray, plotBfskPsd
part2_rayleigh/        runPart2, plotRayleighCheck, plotConstellations, plotEyeDiagrams,
                       plotAwgnVsRayleigh, plotSerAll
part4_coding/          runPart4, simulateCodedLink, codedTheory, channelEncode/Decode,
                       bchSetup/bchEncodeOwn/bchDecodeOwn (toolbox-free BCH), plot*
part3_ofdm/            runPart3, simulateOfdmPoint, finishPart3, plotOfdmBer, plotOfdmStages
                       repetitionEncode/Decode, interleaveIndex,
                       ofdmMap/Demap, ofdmModulate/Demodulate, ofdmChannel, displayName
results/               all generated figures
```
## Conventions (same in all parts)
`bits`, `symbols`, `scheme`, `snrDB`, `N0`, `Eb`, `ber`, `ser`, `cfg`, `R` – camelCase functions.
Single carrier: SNR = Eb/N0 with Eb = 1.  OFDM: SNR = Es/N0 (as in the original Part 3).
Schemes: `'BPSK' 'QPSK' 'QPSK_NonGray' '8PSK' '16QAM' 'BFSK'`.

## Old file -> new file
| Old | New |
|---|---|
| P1 `mapper` / P2 `modulate` / P3 `mapper` | `core/modulate` (+ `ofdmMap`) |
| P1 `demapper` / P2 `demodulate` / P3 `demapper` | `core/demodulate` (+ `ofdmDemap`) |
| P1 noise code (5 copies), P2 `awgnNoise`, P3 noise lines | `core/awgnNoise` |
| P2 `rayleighChannel`, P3 `randn` fading lines | `core/rayleighChannel` |
| P2 `transmit`, `equalize`, P3 `Y./H` | `core/transmit`, `core/equalize` |
| P1 BER lines (5 copies), P2 `runOne`, `sweep` | `core/simulateLink`, `core/sweepSnr` |
| P1 theory lines, P2 `berTheory` | `core/berTheory` |
| P1 `main.m` | `part1_awgn/runPart1` |
| P1 `BFSK.m` | `core/` (BFSK scheme) + `part1_awgn/plotBfskPsd` |
| P2 `plotBerAll/Each/...`, `saveFig` | `core/` (shared with Part 1) and `part2_rayleigh/` |
| P3 `Project3.m` | `part3_ofdm/` (split into blocks) |
| P4 `main_part4.m` | `part4_coding/` (`runPart4`, `simulateCodedLink`, `codedTheory`, plots) |
| P4 `simCoded` (own noise, own Eb, `mapper`/`demapper`) | `simulateCodedLink` using `core/modulate`, `transmit`, `demodulate` |
| P4 `QPSK_Gray` | `'QPSK'` |

## Part 4 notes
* Hamming uses MATLAB `encode`/`decode`. BCH uses `bchenc`/`bchdec` if the Communications Toolbox
  is installed; otherwise the toolbox-free `bchEncodeOwn`/`bchDecodeOwn` (same (255,131) code, t = 18).
* Eb/N0 is per information bit: modulate() gives Ec = 1, so N0 = 1 / (R * Eb/N0), R = k/n.
