# Cutout quality report

Cutout network: BiRefNet Lite 1024 (Core ML, CPU), loaded in 8.7 s.

Network probe on M_beige_carpet__jacket_beige_closeup: raw output -20.375 to 17.250, mean -5.074; item area 24.1%; one pass 2.79 s.

Generated 2026-11-29T03:06:02Z. Lower is better for errors; higher for IoU and boundary F.

## Shipping method by scene

| Scene | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% | Gradient | Connectivity | Time | Confidence |
|---|---|---|---|---|---|---|---|---|---|---|---|
| M_beige_carpet__tee_beige_closeup | 0.0684 | 0.609 | 0.117 | 93.16% | 0.12% | 5.10 | 17.35 | 4.15 | 2439.50 | 8.07 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_black_velvet__jacket_black_closeup | 0.9963 | 0.742 | 0.148 | 0.30% | 0.07% | 9.95 | 30.04 | 3.75 | 19.91 | 7.22 s | good |
| M_black_velvet__tee_white_closeup | 0.1538 | 0.001 | 0.500 | 74.56% | 65.40% | 29.79 | 66.56 | 11.00 | 3666.21 | 6.76 s | good |
| M_dark_wood__jacket_navy_closeup | 0.9967 | 0.790 | 0.120 | 0.28% | 0.05% | 9.10 | 28.70 | 3.94 | 13.91 | 5.23 s | good |
| M_dark_wood__tee_navy_closeup | 0.0329 | 0.091 | 0.529 | 94.55% | 65.40% | 28.76 | 50.90 | 7.21 | 4178.93 | 8.74 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_dark_wood__tee_white_closeup | 0.9998 | 1.000 | 0.037 | 0.02% | 0.00% | 1.85 | 4.44 | 0.14 | 1.61 | 9.80 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_denim__jacket_grey_closeup | 0.9977 | 0.806 | 0.103 | 0.18% | 0.06% | 5.54 | 17.76 | 3.45 | 11.75 | 10.95 s | good |
| M_denim__tee_grey_closeup | 0.5846 | 0.002 | 0.499 | 3.30% | 65.39% | 28.08 | 59.30 | 7.12 | 1800.67 | 9.29 s | check: The item fills almost the whole frame |
| M_denim__tee_white_closeup | 0.5149 | 0.002 | 0.500 | 14.84% | 65.39% | 25.81 | 59.14 | 8.42 | 2101.65 | 8.96 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_floral_pattern__jacket_navy_closeup | 0.9965 | 0.754 | 0.127 | 0.30% | 0.05% | 9.79 | 30.30 | 4.40 | 15.19 | 6.93 s | good |
| M_floral_pattern__tee_navy_closeup | 0.0374 | 0.000 | 0.500 | 93.81% | 65.40% | 30.34 | 56.21 | 7.92 | 4159.68 | 9.33 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_floral_pattern__tee_white_closeup | 0.3653 | 0.002 | 0.500 | 39.58% | 65.39% | 24.46 | 55.57 | 11.06 | 2769.13 | 8.57 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_gingham__jacket_grey_closeup | 0.9784 | 0.603 | 0.182 | 0.10% | 2.11% | 9.11 | 35.06 | 4.84 | 64.19 | 7.24 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__tee_black_closeup | 0.0601 | 0.634 | 0.677 | 90.06% | 65.39% | 32.50 | 64.17 | 3.27 | 4056.80 | 9.25 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_gingham__tee_grey_closeup | 0.0464 | 0.002 | 0.500 | 92.32% | 65.40% | 19.41 | 40.85 | 8.37 | 4118.60 | 8.09 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_grey_concrete__jacket_grey_closeup | 0.9977 | 0.809 | 0.102 | 0.18% | 0.05% | 5.11 | 16.54 | 3.41 | 11.72 | 3.88 s | good |
| M_grey_concrete__tee_grey_closeup | 0.1329 | 0.002 | 0.500 | 78.01% | 65.40% | 20.00 | 41.64 | 7.63 | 3748.95 | 6.57 s | good |
| M_grey_towel__jacket_grey_closeup | 0.9974 | 0.781 | 0.113 | 0.21% | 0.05% | 5.87 | 17.86 | 3.90 | 12.71 | 6.04 s | good |
| M_grey_towel__tee_black_closeup | 0.0004 | 0.962 | 0.842 | 99.94% | 65.38% | 46.58 | 64.72 | 0.46 | 4310.83 | 10.55 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_grey_towel__tee_grey_closeup | 0.0949 | 0.470 | 0.227 | 90.48% | 0.31% | 10.15 | 35.56 | 6.07 | 2375.72 | 10.65 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_light_wood__jacket_navy_closeup | 0.9973 | 0.829 | 0.107 | 0.22% | 0.05% | 8.58 | 25.24 | 3.63 | 12.38 | 4.04 s | good |
| M_light_wood__tee_navy_closeup | 0.0630 | 0.106 | 0.532 | 89.59% | 65.40% | 32.50 | 56.71 | 7.42 | 4052.23 | 8.39 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_light_wood__tee_white_closeup | 0.9999 | 1.000 | 0.029 | 0.01% | 0.00% | 1.52 | 3.67 | 0.24 | 10.42 | 8.51 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_marble__jacket_beige_closeup | 0.9983 | 0.836 | 0.086 | 0.12% | 0.05% | 5.32 | 14.61 | 2.90 | 10.30 | 6.28 s | good |
| M_marble__tee_beige_closeup | 0.1254 | 0.561 | 0.186 | 87.44% | 0.15% | 6.73 | 17.05 | 4.90 | 2294.91 | 8.39 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_marble__tee_black_closeup | 0.5941 | 0.000 | 0.499 | 1.76% | 65.36% | 19.29 | 34.35 | 6.76 | 1775.78 | 8.95 s | check: The item fills almost the whole frame |
| M_navy_bedding__jacket_navy_closeup | 0.9969 | 0.796 | 0.128 | 0.25% | 0.05% | 10.56 | 29.03 | 4.20 | 13.75 | 5.85 s | good |
| M_navy_bedding__tee_navy_closeup | 0.1133 | 0.155 | 0.426 | 82.53% | 54.21% | 31.06 | 64.20 | 7.05 | 3573.19 | 9.75 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_navy_bedding__tee_white_closeup | 0.9999 | 1.000 | 0.028 | 0.01% | 0.00% | 1.48 | 3.38 | 0.12 | 2.20 | 8.53 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_pink_carpet__jacket_pink_closeup | 0.8402 | 0.265 | 0.246 | 0.04% | 18.98% | 17.06 | 67.62 | 7.74 | 493.34 | 5.97 s | good |
| M_pink_carpet__tee_pink_closeup | 0.0386 | 0.350 | 0.376 | 96.13% | 0.36% | 26.07 | 70.81 | 6.91 | 2523.82 | 9.73 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_red_blanket__jacket_red_closeup | 0.9950 | 0.634 | 0.108 | 0.44% | 0.06% | 10.87 | 33.77 | 6.06 | 19.93 | 6.15 s | good |
| M_red_blanket__tee_red_closeup | 0.0002 | 0.087 | 0.570 | 99.97% | 23.56% | 45.90 | 86.49 | 8.52 | 3149.05 | 14.76 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_red_blanket__tee_white_closeup | 0.0770 | 0.319 | 0.625 | 87.27% | 65.40% | 44.42 | 87.25 | 5.71 | 3986.60 | 7.14 s | good |
| M_white_plaster__jacket_white_closeup | 0.9971 | 0.808 | 0.114 | 0.17% | 0.12% | 7.61 | 25.54 | 3.36 | 14.75 | 8.36 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_plaster__tee_white_closeup | 0.5383 | 0.002 | 0.500 | 10.96% | 65.40% | 21.80 | 47.58 | 7.79 | 2005.38 | 6.02 s | check: The item fills almost the whole frame |
| M_white_sheet__jacket_white_closeup | 0.0215 | 0.111 | 0.488 | 97.85% | 0.06% | 31.56 | 62.06 | 23.86 | 2515.20 | 8.63 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_sheet__tee_black_closeup | 0.0002 | 0.999 | 0.846 | 99.96% | 65.38% | 51.65 | 64.83 | 0.53 | 4312.63 | 9.03 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_sheet__tee_white_closeup | 0.0978 | 0.129 | 0.404 | 88.35% | 19.08% | 19.05 | 51.87 | 9.41 | 2808.41 | 11.52 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_002__jacket_closeup | 0.9961 | 0.724 | 0.136 | 0.34% | 0.05% | 9.60 | 29.40 | 4.68 | 16.48 | 4.31 s | good |
| X_003__jacket_closeup | 0.9973 | 0.816 | 0.102 | 0.21% | 0.06% | 8.26 | 24.05 | 3.31 | 12.53 | 4.27 s | check: Item and background are similar in colour, so edges may be soft |
| X_004__jacket_closeup | 0.9978 | 0.854 | 0.086 | 0.01% | 0.21% | 6.43 | 20.46 | 2.59 | 10.46 | 4.06 s | good |
| X_005__tee_closeup | 0.1582 | 0.052 | 0.517 | 74.14% | 63.47% | 35.34 | 68.70 | 7.92 | 3594.40 | 8.66 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_006__trousers_closeup | 0.6527 | 0.378 | 0.270 | 0.03% | 53.16% | 19.36 | 50.22 | 10.44 | 1363.07 | 6.75 s | good |
| X_007__tee_closeup | 0.8254 | 0.477 | 0.199 | 0.02% | 21.13% | 8.67 | 35.55 | 3.37 | 531.08 | 9.07 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_009__trousers_closeup | 0.9985 | 0.968 | 0.075 | 0.11% | 0.03% | 5.65 | 17.46 | 1.36 | 5.88 | 9.82 s | good |
| X_010__tee_closeup | 0.1047 | 0.176 | 0.412 | 84.16% | 51.26% | 37.97 | 83.18 | 7.01 | 3538.47 | 9.61 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_011__bag_closeup | 0.9947 | 0.741 | 0.196 | 0.10% | 0.43% | 8.88 | 21.29 | 6.18 | 40.50 | 9.65 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_012__jacket_closeup | 0.9964 | 0.732 | 0.142 | 0.16% | 0.20% | 8.60 | 24.19 | 4.17 | 16.30 | 4.67 s | check: Item and background are similar in colour, so edges may be soft |
| X_013__jacket_closeup | 0.9961 | 0.719 | 0.147 | 0.29% | 0.10% | 7.64 | 22.41 | 4.22 | 15.97 | 4.73 s | good |
| X_014__jacket_closeup | 0.9964 | 0.734 | 0.138 | 0.31% | 0.05% | 5.37 | 15.24 | 4.44 | 15.42 | 5.76 s | good |
| X_015__tee_closeup | 0.1034 | 0.535 | 0.147 | 89.64% | 0.20% | 4.67 | 14.05 | 4.90 | 2351.34 | 8.87 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_016__jacket_closeup | 0.9969 | 0.783 | 0.110 | 0.20% | 0.11% | 9.79 | 35.08 | 3.91 | 12.86 | 4.36 s | good |
| X_017__trousers_closeup | 0.7796 | 0.674 | 0.289 | 21.80% | 0.30% | 17.33 | 57.27 | 8.26 | 575.82 | 4.26 s | check: Item and background are similar in colour, so edges may be soft |
| X_018__bag_closeup | 0.9977 | 0.975 | 0.102 | 0.00% | 0.23% | 7.27 | 18.63 | 2.01 | 8.41 | 4.42 s | good |
| X_019__tee_closeup | 0.5190 | 0.001 | 0.500 | 14.16% | 65.39% | 29.35 | 65.01 | 10.01 | 2087.94 | 8.26 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_020__jacket_closeup | 0.9924 | 0.734 | 0.137 | 0.12% | 0.65% | 7.51 | 27.13 | 3.79 | 26.40 | 7.00 s | check: Some background may be left between parts of the item |
| X_021__bag_closeup | 0.9945 | 0.797 | 0.201 | 0.06% | 0.49% | 9.91 | 25.12 | 6.39 | 21.70 | 5.34 s | check: Item and background are similar in colour, so edges may be soft |
| X_023__jacket_closeup | 0.9927 | 0.718 | 0.148 | 0.29% | 0.44% | 7.87 | 23.75 | 4.50 | 24.90 | 4.72 s | good |
| X_024__jacket_closeup | 0.9958 | 0.820 | 0.077 | 0.05% | 0.37% | 4.99 | 16.68 | 2.45 | 15.94 | 5.26 s | good |
| X_025__bag_closeup | 0.9964 | 0.955 | 0.137 | 0.02% | 0.34% | 10.05 | 27.76 | 3.93 | 13.93 | 5.00 s | check: Item and background are similar in colour, so edges may be soft |
| X_026__tee_closeup | 0.2955 | 0.001 | 0.500 | 51.16% | 65.29% | 28.48 | 61.86 | 9.15 | 3075.97 | 8.29 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_027__trousers_closeup | 0.0011 | 0.702 | 0.637 | 99.88% | 8.95% | 33.45 | 61.19 | 7.16 | 2797.15 | 8.06 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_028__jacket_closeup | 0.9974 | 0.819 | 0.095 | 0.21% | 0.06% | 5.61 | 17.89 | 3.10 | 11.49 | 4.78 s | good |
| X_029__jacket_closeup | 0.9918 | 0.753 | 0.127 | 0.12% | 0.70% | 7.62 | 29.12 | 3.63 | 27.02 | 4.06 s | check: Some background may be left between parts of the item |
| X_030__tee_closeup | 0.0377 | 0.001 | 0.500 | 93.77% | 65.40% | 17.83 | 34.45 | 8.01 | 4158.29 | 8.82 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_032__bag_closeup | 0.9981 | 0.999 | 0.076 | 0.00% | 0.19% | 6.62 | 16.21 | 1.29 | 6.14 | 5.09 s | good |
| X_033__trousers_closeup | 0.7078 | 0.569 | 0.462 | 25.14% | 5.75% | 20.49 | 40.69 | 9.91 | 796.43 | 13.80 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_034__jacket_closeup | 0.9880 | 0.675 | 0.138 | 0.03% | 1.19% | 7.61 | 42.27 | 3.47 | 36.94 | 10.19 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_035__trousers_closeup | 0.9050 | 0.475 | 0.383 | 1.21% | 9.16% | 17.76 | 38.57 | 10.41 | 272.02 | 10.06 s | check: Item and background are similar in colour, so edges may be soft |
| X_036__tee_closeup | 0.0377 | 0.079 | 0.511 | 93.77% | 65.39% | 37.07 | 71.21 | 7.56 | 4160.39 | 9.24 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_037__bag_closeup | 0.9995 | 1.000 | 0.051 | 0.04% | 0.01% | 3.53 | 9.52 | 0.47 | 3.05 | 6.50 s | good |
| X_038__tee_closeup | 0.0381 | 0.511 | 0.307 | 96.19% | 0.11% | 10.92 | 38.44 | 5.12 | 2516.46 | 9.49 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_039__jacket_closeup | 0.9989 | 0.852 | 0.067 | 0.03% | 0.08% | 5.08 | 19.77 | 2.29 | 8.41 | 5.07 s | good |

## Methods compared (mean over scenes)

| Method | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% |
|---|---|---|---|---|---|---|---|
| new | 0.6166 | 0.539 | 0.287 | 33.20% | 21.37% | 16.53 | 38.41 |

**No cutout produced** (Apple's model found no subject; the app keeps these as originals and flags them): M_beige_carpet__jacket_beige_closeup, M_beige_carpet__tee_black_closeup, M_black_velvet__tee_black_closeup, M_grey_concrete__tee_white_closeup, M_pink_carpet__tee_black_closeup, M_white_plaster__tee_black_closeup, X_000__trousers_closeup, X_001__bag_closeup, X_008__bag_closeup, X_022__trousers_closeup, X_031__trousers_closeup. Not included in the means above.

## Why no cutout

| Scene | Reason |
|---|---|
| M_beige_carpet__jacket_beige_closeup | Nothing to remove, the item fills the photo |
| M_beige_carpet__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_black_velvet__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_grey_concrete__tee_white_closeup | Nothing to remove, the item fills the photo |
| M_pink_carpet__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_white_plaster__tee_black_closeup | Nothing to remove, the item fills the photo |
| X_000__trousers_closeup | Nothing to remove, the item fills the photo |
| X_001__bag_closeup | Nothing to remove, the item fills the photo |
| X_008__bag_closeup | Nothing to remove, the item fills the photo |
| X_022__trousers_closeup | Nothing to remove, the item fills the photo |
| X_031__trousers_closeup | Nothing to remove, the item fills the photo |

Peak memory of the whole benchmark process: 4852 MB.

No baseline yet; baseline_candidate.json can be committed as QA/baseline.json.
