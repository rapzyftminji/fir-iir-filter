# Digital Filtering & ECG Segmentation

A Delphi/Pascal application for interactive digital filter design (IIR and FIR) and ECG signal segmentation with spectral analysis.

## Overview

This application provides three main functionalities through a tabbed interface:

1. **IIR Filter Design** - Interactive second-order recursive filter design with z-plane visualization
2. **FIR Filter Design** - Windowing method-based non-recursive filter implementation
3. **ECG Segmentation** - Automatic extraction and frequency analysis of cardiac cycle components

## Features

### Tab 1: IIR Filter Design
- **Filter Types**: Low-Pass Filter (LPF), High-Pass Filter (HPF), Band-Pass Filter (BPF), Band-Stop Filter (BSF)
- **Interactive Design**: Adjustable pole placement using scroll bars
  - **r-value control**: 0.000 to 0.999 (pole radius)
  - **θ-value control**: 0° to 180° (pole angle, for BPF/BSF only)
- **Z-Plane Visualization**: Real-time pole-zero plot on unit circle
  - Unit circle display
  - Pole markers (×)
  - Zero markers (○)
  - Real and imaginary axes
- **ECG Filtering**: Apply designed filters to loaded ECG data
- **DC Removal**: Automatic DC offset removal from signals
- **DFT Analysis**: Frequency domain visualization
- **Filter Coefficients**: Real-time display of transfer function coefficients (b0, b1, b2, a1, a2)

### Tab 2: FIR Filter Design
- **Filter Types**: LPF, HPF, BPF, BSF using windowing method
- **Configurable Parameters**:
  - **FcL**: Lower cutoff frequency (Hz)
  - **FcH**: Upper cutoff frequency (Hz)
  - **M**: Filter order (automatically adjusted to odd number)
- **Hamming Window**: Applied to ideal impulse response
- **Zero-Phase Filtering**: Forward-backward filtering for linear phase response
- **DC Removal**: Automatic mean removal for HPF and BPF
- **Frequency Response**: Filtered signal visualization

### Tab 3: ECG Signal Segmentation
- **Automatic R-Peak Detection**: Finds dominant QRS complex in middle 50% of signal
- **One-Beat Extraction**: Isolates single cardiac cycle
  - 0.4s before R-peak to 0.6s after R-peak
- **Component Segmentation** (with zero-padding):
  - **P-Wave**: 0.4s to 0.07s before R-peak
  - **QRS Complex**: 0.08s before to 0.05s after R-peak
  - **T-Wave**: 0.1s to 0.70s after R-peak
- **DFT Analysis**: Individual frequency analysis for each component
- **Spectral Metrics**: Automatic calculation of:
  - Mean Power Frequency (MPF)
  - Center Frequency (CF)

## Running the Program

### Pre-compiled Executable (Recommended)

1. Navigate to the `Win32/Debug` folder
2. Double-click `Project3.exe` to launch the application

**System Requirements:**
- Windows OS (Windows 7 or later)
- No additional dependencies required for the executable
- **Automatic R-Peak Detection**: Finds dominant QRS complex in loaded ECG
- **One-Beat Extraction**: Isolates single cardiac cycle (0.4s before to 0.6s after R-peak)
- **Component Segmentation**:
  - **P-Wave**: 0.4s to 0.07s before R-peak
  - **QRS Complex**: 0.08s before to 0.05s after R-peak
  - **T-Wave**: 0.1s to 0.70s after R-peak
- **Zero-Padding**: Segments isolated with zero-padding outside time windows
- **DFT Analysis**: Individual frequency analysis for each morphology component
- **Spectral Metrics**: Automatic calculation of MPF and CF for each segment

### Final Project: Advanced ECG Analysis
- Complete ECG cycle segmentation with windowing
- P-wave, QRS complex, and T-wave extraction
- Individual component FFT analysis with power-of-2 zero-padding
- Spectral metrics calculation (MPF & CF) for each segment
- Comparative analysis: Rectangular vs Hanning windowing
- Side-by-side visualization of raw and windowed segments

## Running the Program

### Pre-compiled Executable (Recommended)

The easiest way to run the program is to use the pre-compiled executable:

1. Navigate to the `Win32/Debug` folder in any of the assignment directories:
2. Double-click the `.exe` file (typically `Project3.exe`) to launch the application

### Building from Source

**Requirements:**
- Embarcadero Delphi RAD Studio (or compatible Pascal compiler)
- TeeChart components for visualization

**Steps:**
1. Open `Project3.dproj` in Delphi IDE
2. Build the project (Project → Build)
3. Run or compile to generate the executable in the Win32 folder

## Usage

#### IIR Filter (Tab 1)
1. **Load ECG Data**:
   - Click "Load Data" button to import ECG signal file
   - View raw signal and DC-removed signal
2. **Design Filter**:
   - Select filter type from RadioGroup: LPF, HPF, BPF, or BSF
   - Adjust **r-value** using ScrollBar1 (0.000 - 0.999)
   - Adjust **θ-value** using ScrollBar2 (0° - 180°) for BPF/BSF
   - Observe pole-zero plot updating in real-time
3. **Apply and Analyze**:
   - View filtered ECG signal automatically
   - Click "DFT Analysis" to see frequency spectrum
   - Review filter coefficients in ListBox

#### FIR Filter (Tab 2)
1. **Configure Filter Parameters**:
   - Enter **FcL** (lower cutoff frequency in Hz)
   - Enter **FcH** (upper cutoff frequency in Hz)
   - Enter **M** (filter order, will be adjusted to odd number)
   - Select filter type: LPF, HPF, BPF, or BSF
2. **Apply Filter**:
   - Click "Enter" button to design and apply filter
   - View filtered signal and frequency response

#### Segmentation (Tab 3)
1. **Extract One Beat**:
   - Ensure ECG data is loaded (Tab 1)
   - Click "Segmented Signal" to extract and display one cardiac cycle
   - View automatic segmentation of P-wave, QRS complex, and T-wave
2. **Analyze Components**:
   - Click "DFT Analysis" to compute frequency spectrum of each morphology
   - Review spectral metrics (MPF and CF) for each component in ListBox

### Final Project: Advanced ECG Analysis
1. **Load ECG Data**:
   - Click "Load ECG Data" to import signal file
   - View raw signal and windowed versions (Rectangular and Hanning)
2. **Segment and Analyze**:
   - Click "Analyze Segments" to perform automatic segmentation
   - View individual plots for P-wave, QRS complex, and T-wave
   - Compare raw vs windowed segments
3. **Review Results**:
   - Examine FFT analysis for each component with both window types
   - Compare spectral metrics (MPF and CF) across different windows
   - Evaluate the effect of windowing on frequency domain characteristics

## Technical Details

### FFT Implementation
- **Algorithm**: Cooley-Tukey radix-2 decimation-in-time
- **Transform Sizes**: Up to 16384 points (2^14)
- **Zero-Padding**: Automatic padding to next power-of-2 for non-conforming lengths
- **Bit-Reversal**: In-place indexing for memory efficiency
- **Normalization**: Proper scaling for IFFT operations

### Digital Filter Design

#### IIR Filters (Second-Order Sections)
- **LPF**: Transfer function H(z) = G(1 + z^-1) / (1 - az^-1), G = (1-a)/2
- **HPF**: Transfer function H(z) = G(1 - z^-1) / (1 - az^-1), G = (1+a)/2
- **BPF**: Transfer function H(z) = G(1 - z^-2) / (1 + a₁z^-1 + a₂z^-2), G = (1-r²)
- **BSF**: Transfer function H(z) = G(1 + b₁z^-1 + z^-2) / (1 + a₁z^-1 + a₂z^-2)
- **Pole Placement**: Direct r and θ specification in z-plane
- **Stability**: Poles constrained within unit circle (r < 1)

#### FIR Filters (Windowing Method)
- **Window Type**: Hamming window applied to ideal impulse response
- **Filter Order**: User-configurable (automatically adjusted to odd)
- **Zero-Phase**: Achieved through forward-backward filtering
- **DC Adjustment**: Mean removal for HPF and BPF to ensure zero DC gain
- **Cutoff Frequencies**: Normalized to sampling frequency

### ECG Processing

#### Signal Characteristics
- **Sampling Frequency**: 360 Hz (Assignment 2 & Final Project), 256 Hz (Assignment 1)
- **Input Format**: Tab/space-separated text files (time, amplitude)
- **DC Removal**: Mean subtraction across entire signal

#### R-Peak Detection
- **Search Window**: Middle 50% of signal (25% to 75%)
- **Method**: Simple maximum value detection
- **Robustness**: Designed for clean ECG signals with prominent QRS

#### Cardiac Cycle Segmentation
- **One-Beat Window**: 0.4s before R-peak to 0.6s after R-peak
- **Component Timing** (relative to R-peak):
  - **P-Wave**: -0.4s to -0.07s
  - **QRS Complex**: -0.08s to +0.05s
  - **T-Wave**: +0.1s to +0.70s
- **Zero-Padding**: Used to isolate individual components while maintaining time alignment

### Spectral Metrics
- **Mean Power Frequency (MPF)**: 
  - Formula: MPF = Σ(f·P(f)) / Σ(P(f))
  - Represents weighted average frequency of power spectrum
  - DC component excluded from calculation
- **Center Frequency (CF)**: 
  - Frequency dividing power spectrum into two equal-power regions
  - Uses linear interpolation for precise calculation
  - Represents median frequency of power distribution

## File Format

The program accepts ECG data files in tab/space-separated text format:
```
time_value1    signal_value1
time_value2    signal_value2
time_value3    signal_value3
...
```

Example:
```
0.000    0.145
0.003    0.150
0.006    0.142
...
```

### Key Files in Each Assignment
- **`Project3.dpr`** - Delphi project file, entry point
- **`Unit2.pas`** - Main implementation (signal processing algorithms)
- **`Unit2.dfm`** - Visual form designer file (GUI layout)
- **`Win32/Debug/`** - Contains compiled executable ready to run
- **`data/`** - Sample ECG data files for testing (Assignments 2 & Final)

## Key Algorithms Implemented

### 1. IIR Filter Design
- Second-order sections (biquad filters)
- Direct pole-zero placement in z-domain
- Real-time coefficient calculation

### 2. FIR Filter Design
- Windowing method with Hamming window
- Linear phase response
- Zero-phase filtering via forward-backward passes

### 3. ECG Signal Processing
- Automatic R-peak detection
- Morphology-based segmentation
- Zero-padded component extraction

### 4. Spectral Analysis
- Power spectrum calculation
- Mean Power Frequency (MPF) computation
- Center Frequency (CF) estimation

## Dependencies

- **Embarcadero Delphi RAD Studio** (XE7 or later recommended)
- **TeeChart VCL** - For charting and visualization components
  - TChart, TLineSeries, TBarSeries, TPointSeries
  - VCLTee.TeeGDIPlus for enhanced graphics
- **VCL Components** - Standard Visual Component Library

## Performance Notes

- **Filter Processing**: IIR filters are more computationally efficient than FIR
- **Real-time Plotting**: May slow down with very long signals (>10,000 samples)
- **Memory Usage**: Large arrays used; suitable for signals up to ~100,000 samples

## Educational Value

This project suite is ideal for:
- Learning digital signal processing fundamentals
- Understanding FFT algorithm implementation
- Exploring digital filter design (IIR and FIR)
- Analyzing biomedical signals (ECG)
- Visualizing frequency domain characteristics
- Comparing different windowing and filtering techniques

## License

Educational project for signal processing and biomedical signal analysis exploration.

## Author

Created as part of **PSB** (Pengolahan Sinyal Biomedis / Biomedical Signal Processing) coursework.

---

**Note**: This is an educational implementation focused on clarity and learning rather than production-grade performance. For clinical or research applications, please use validated and certified medical signal processing software.
