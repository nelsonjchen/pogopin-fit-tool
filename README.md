# Pogo Pin Fit Tool

This project generates a 3D printable test block to determine the optimal hole diameter for fitting **P50B** (and similar) pogo pins.

## Purpose
When working with pogo pins (Spring Loaded Test Probes), finding the perfect press-fit hole size can be difficult due to printer tolerances and material shrinkage. This tool prints a block with a range of hole sizes (0.5mm - 1.2mm) so you can physically test which hole provides the best fit for your specific pins.

## Hardware
This tool was designed for P50B pins:
*   [Amazon Link](https://amzn.to/3YqRBt8)
*   **Dimensions:** ~0.65mm barrel diameter, 0.5mm tip.

## Usage
1.  Generate the STL using the provided Makefile: `make`
2.  Print `pogopin_fit.stl` with your standard settings.
3.  Test fit your pogo pins into the holes.
4.  Note the labeled diameter that provides the best hold without being too tight.
