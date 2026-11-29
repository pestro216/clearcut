# Cutout quality report

Cutout network: BiRefNet Lite 1024 (Core ML, CPU), loaded in 6.3 s.

Network probe on M_beige_carpet__bag_beige_small: raw output -31.906 to 21.094, mean -10.979; item area 2.3%; one pass 2.11 s.

Generated 2026-11-29T00:18:45Z. Lower is better for errors; higher for IoU and boundary F.

## Shipping method by scene

| Scene | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% | Gradient | Connectivity | Time | Confidence |
|---|---|---|---|---|---|---|---|---|---|---|---|
| M_beige_carpet__bag_black_normal | 0.9861 | 0.850 | 0.131 | 0.07% | 1.34% | 10.38 | 25.77 | 4.53 | 9.49 | 4.98 s | good |
| M_beige_carpet__bag_patterned_normal | 0.9931 | 0.983 | 0.064 | 0.10% | 0.59% | 5.97 | 21.64 | 1.94 | 4.27 | 5.38 s | good |
| M_beige_carpet__bag_red_normal | 0.9919 | 0.951 | 0.068 | 0.08% | 0.74% | 5.84 | 20.99 | 2.40 | 4.71 | 5.42 s | good |
| M_beige_carpet__jacket_beige_closeup | 0.3609 | 0.374 | 0.390 | 63.83% | 0.21% | 23.17 | 60.32 | 9.72 | 1776.20 | 6.11 s | good |
| M_beige_carpet__jacket_navy_normal | 0.9955 | 0.836 | 0.082 | 0.13% | 0.32% | 8.80 | 34.33 | 3.00 | 8.31 | 3.84 s | good |
| M_beige_carpet__jacket_yellow_normal | 0.9971 | 0.880 | 0.080 | 0.15% | 0.15% | 7.56 | 26.99 | 2.07 | 7.60 | 3.42 s | good |
| M_beige_carpet__tee_black_closeup | 0.0827 | 0.690 | 0.676 | 87.07% | 56.48% | 36.11 | 63.59 | 3.31 | 3961.19 | 6.29 s | good |
| M_beige_carpet__tee_pink_normal | 0.9951 | 0.934 | 0.098 | 0.04% | 0.45% | 6.32 | 28.87 | 3.57 | 6.40 | 2.91 s | check: Item and background are similar in colour, so edges may be soft |
| M_beige_carpet__tee_white_normal | 0.9920 | 0.844 | 0.159 | 0.06% | 0.74% | 8.23 | 33.30 | 5.71 | 12.68 | 2.84 s | good |
| M_beige_carpet__trousers_beige_normal | 0.9689 | 0.771 | 0.251 | 0.09% | 3.12% | 11.04 | 40.61 | 10.61 | 53.56 | 2.82 s | check: Item and background are similar in colour, so edges may be soft |
| M_beige_carpet__trousers_grey_normal | 0.9742 | 0.790 | 0.219 | 0.06% | 2.59% | 10.18 | 40.05 | 10.06 | 42.84 | 2.80 s | check: Item and background are similar in colour, so edges may be soft |
| M_black_velvet__bag_beige_normal | 0.9971 | 1.000 | 0.038 | 0.00% | 0.29% | 2.89 | 8.62 | 0.44 | 2.24 | 4.34 s | good |
| M_black_velvet__bag_black_small | 0.7159 | 0.805 | 0.356 | 0.36% | 39.19% | 24.77 | 66.08 | 3.19 | 42.60 | 8.11 s | check: Item and background are similar in colour, so edges may be soft |
| M_black_velvet__bag_grey_normal | 0.9988 | 1.000 | 0.036 | 0.02% | 0.10% | 2.57 | 7.83 | 0.22 | 1.39 | 4.90 s | good |
| M_black_velvet__jacket_black_closeup | 0.9964 | 0.760 | 0.147 | 0.26% | 0.10% | 10.44 | 32.51 | 4.06 | 17.58 | 2.82 s | good |
| M_black_velvet__jacket_pink_normal | 0.9980 | 0.880 | 0.053 | 0.03% | 0.17% | 5.24 | 19.11 | 1.46 | 5.45 | 2.83 s | good |
| M_black_velvet__jacket_white_normal | 0.9985 | 0.880 | 0.050 | 0.02% | 0.13% | 3.70 | 10.81 | 1.30 | 4.40 | 3.05 s | good |
| M_black_velvet__tee_navy_normal | 0.9978 | 0.998 | 0.088 | 0.00% | 0.22% | 6.81 | 19.46 | 1.09 | 4.44 | 2.73 s | good |
| M_black_velvet__tee_white_closeup | 0.0000 | 1.000 | 0.866 | 100.00% | 56.48% | 48.38 | 65.65 | 0.02 | 4314.25 | 7.36 s | good |
| M_black_velvet__tee_yellow_normal | 0.9985 | 1.000 | 0.029 | 0.00% | 0.15% | 1.82 | 4.78 | 0.23 | 1.42 | 3.63 s | good |
| M_black_velvet__trousers_black_normal | 0.9969 | 0.981 | 0.257 | 0.08% | 0.23% | 19.77 | 40.78 | 10.47 | 32.84 | 2.78 s | check: Item and background are similar in colour, so edges may be soft |
| M_black_velvet__trousers_patterned_normal | 0.9996 | 0.994 | 0.031 | 0.01% | 0.03% | 2.83 | 8.69 | 0.33 | 0.57 | 2.86 s | good |
| M_black_velvet__trousers_red_normal | 0.9991 | 0.990 | 0.042 | 0.05% | 0.05% | 4.60 | 12.78 | 0.69 | 2.24 | 3.11 s | good |
| M_dark_wood__bag_navy_small | 0.9915 | 1.000 | 0.089 | 0.40% | 0.45% | 7.84 | 30.47 | 0.47 | 1.98 | 8.14 s | good |
| M_dark_wood__bag_pink_normal | 0.9992 | 1.000 | 0.045 | 0.06% | 0.02% | 3.93 | 9.19 | 0.34 | 2.13 | 4.94 s | good |
| M_dark_wood__bag_white_normal | 0.9993 | 1.000 | 0.042 | 0.05% | 0.01% | 3.07 | 7.46 | 0.30 | 1.95 | 4.52 s | good |
| M_dark_wood__jacket_black_normal | 0.9950 | 0.856 | 0.120 | 0.28% | 0.22% | 8.17 | 25.48 | 3.62 | 11.89 | 2.74 s | check: Item and background are similar in colour, so edges may be soft |
| M_dark_wood__jacket_navy_closeup | 0.9963 | 0.742 | 0.135 | 0.28% | 0.09% | 9.13 | 29.21 | 4.53 | 16.77 | 3.16 s | good |
| M_dark_wood__jacket_patterned_normal | 0.9952 | 0.861 | 0.095 | 0.36% | 0.11% | 9.11 | 33.59 | 3.18 | 8.95 | 3.88 s | good |
| M_dark_wood__jacket_red_normal | 0.9977 | 0.880 | 0.057 | 0.14% | 0.09% | 6.24 | 23.55 | 1.49 | 5.59 | 3.52 s | good |
| M_dark_wood__tee_beige_normal | 0.9995 | 1.000 | 0.041 | 0.05% | 0.00% | 1.90 | 4.60 | 0.27 | 1.04 | 3.44 s | good |
| M_dark_wood__tee_grey_normal | 0.9992 | 1.000 | 0.059 | 0.07% | 0.00% | 2.78 | 8.16 | 0.70 | 2.81 | 3.55 s | good |
| M_dark_wood__trousers_navy_normal | 0.9982 | 0.996 | 0.082 | 0.00% | 0.18% | 7.15 | 17.07 | 1.55 | 5.03 | 3.10 s | good |
| M_dark_wood__trousers_yellow_normal | 0.9987 | 0.992 | 0.055 | 0.11% | 0.02% | 4.10 | 10.95 | 0.99 | 3.93 | 3.29 s | good |
| M_denim__bag_black_normal | 0.9956 | 0.993 | 0.058 | 0.00% | 0.44% | 4.84 | 14.59 | 0.91 | 3.08 | 9.85 s | good |
| M_denim__bag_patterned_normal | 0.9978 | 1.000 | 0.024 | 0.02% | 0.21% | 2.59 | 10.15 | 0.20 | 1.02 | 8.95 s | good |
| M_denim__bag_red_normal | 0.9989 | 1.000 | 0.018 | 0.01% | 0.10% | 3.19 | 9.29 | 0.08 | 0.50 | 8.26 s | good |
| M_denim__jacket_navy_normal | 0.9951 | 0.871 | 0.099 | 0.37% | 0.13% | 10.01 | 35.25 | 3.26 | 9.77 | 4.38 s | check: Item and background are similar in colour, so edges may be soft |
| M_denim__jacket_yellow_normal | 0.9984 | 0.884 | 0.046 | 0.07% | 0.09% | 5.54 | 23.39 | 1.27 | 4.60 | 4.92 s | good |
| M_denim__tee_pink_normal | 0.9996 | 1.000 | 0.025 | 0.02% | 0.02% | 2.36 | 7.31 | 0.13 | 0.41 | 4.46 s | good |
| M_denim__tee_white_closeup | 0.6333 | 0.212 | 0.551 | 0.90% | 56.48% | 27.84 | 57.65 | 6.01 | 1588.87 | 7.51 s | check: The item fills almost the whole frame |
| M_denim__tee_white_normal | 0.9995 | 1.000 | 0.044 | 0.05% | 0.00% | 2.89 | 8.80 | 0.31 | 1.24 | 3.92 s | good |
| M_denim__trousers_beige_normal | 0.9989 | 0.996 | 0.049 | 0.07% | 0.03% | 3.53 | 9.31 | 0.81 | 3.06 | 3.37 s | good |
| M_denim__trousers_grey_normal | 0.9966 | 0.986 | 0.107 | 0.04% | 0.31% | 5.74 | 13.56 | 3.06 | 9.29 | 3.83 s | check: Item and background are similar in colour, so edges may be soft |
| M_floral_pattern__bag_pink_normal | 0.9994 | 1.000 | 0.026 | 0.03% | 0.03% | 3.02 | 7.84 | 0.13 | 1.00 | 6.01 s | good |
| M_floral_pattern__bag_white_normal | 0.9994 | 1.000 | 0.042 | 0.05% | 0.01% | 3.12 | 7.45 | 0.29 | 1.84 | 6.81 s | good |
| M_floral_pattern__jacket_black_normal | 0.9938 | 0.797 | 0.136 | 0.38% | 0.24% | 9.17 | 28.11 | 4.48 | 13.56 | 4.42 s | check: Item and background are similar in colour, so edges may be soft |
| M_floral_pattern__jacket_navy_closeup | 0.9962 | 0.731 | 0.141 | 0.29% | 0.09% | 9.81 | 30.28 | 4.80 | 17.40 | 4.68 s | good |
| M_floral_pattern__jacket_patterned_normal | 0.9960 | 0.884 | 0.072 | 0.32% | 0.08% | 7.37 | 29.83 | 2.50 | 7.52 | 5.16 s | good |
| M_floral_pattern__jacket_red_normal | 0.9978 | 0.882 | 0.055 | 0.14% | 0.08% | 6.08 | 23.51 | 1.42 | 5.43 | 3.43 s | good |
| M_floral_pattern__tee_beige_normal | 0.9996 | 1.000 | 0.039 | 0.04% | 0.00% | 1.91 | 4.49 | 0.22 | 0.71 | 3.81 s | good |
| M_floral_pattern__tee_grey_normal | 0.9993 | 1.000 | 0.058 | 0.06% | 0.00% | 2.80 | 8.10 | 0.62 | 2.65 | 3.44 s | good |
| M_floral_pattern__tee_white_closeup | 0.6323 | 0.204 | 0.560 | 1.07% | 56.48% | 27.30 | 54.91 | 6.10 | 1593.75 | 7.53 s | check: The item fills almost the whole frame |
| M_floral_pattern__trousers_navy_normal | 0.9985 | 0.993 | 0.086 | 0.02% | 0.13% | 8.44 | 23.14 | 1.86 | 6.81 | 3.84 s | good |
| M_floral_pattern__trousers_yellow_normal | 0.9988 | 0.990 | 0.051 | 0.10% | 0.02% | 3.92 | 10.99 | 0.92 | 3.73 | 4.00 s | good |
| M_gingham__bag_beige_normal | 0.9934 | 0.961 | 0.095 | 0.06% | 0.61% | 4.76 | 12.97 | 2.61 | 7.63 | 5.23 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__bag_grey_normal | 0.9922 | 0.942 | 0.116 | 0.06% | 0.72% | 5.32 | 15.57 | 3.42 | 10.34 | 6.29 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__jacket_grey_closeup | 0.9846 | 0.604 | 0.178 | 0.15% | 1.42% | 8.12 | 33.09 | 5.44 | 51.44 | 10.60 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__jacket_pink_normal | 0.9961 | 0.859 | 0.078 | 0.15% | 0.25% | 7.61 | 28.89 | 2.25 | 8.38 | 5.30 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__jacket_white_normal | 0.9962 | 0.855 | 0.074 | 0.10% | 0.28% | 5.45 | 24.25 | 2.10 | 8.11 | 5.04 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__tee_black_closeup | 0.6351 | 0.003 | 0.499 | 0.67% | 56.41% | 22.75 | 48.63 | 7.14 | 1577.37 | 8.72 s | check: The item fills almost the whole frame |
| M_gingham__tee_navy_normal | 0.9973 | 0.994 | 0.064 | 0.02% | 0.25% | 5.54 | 24.50 | 1.44 | 3.80 | 4.24 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__tee_yellow_normal | 0.9989 | 0.998 | 0.028 | 0.02% | 0.09% | 2.18 | 7.18 | 0.49 | 1.31 | 3.79 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_black_normal | 0.9977 | 0.997 | 0.050 | 0.04% | 0.19% | 4.04 | 16.72 | 1.36 | 3.89 | 4.27 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_patterned_normal | 0.9965 | 0.978 | 0.041 | 0.03% | 0.32% | 3.36 | 13.69 | 1.44 | 4.78 | 4.43 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_red_normal | 0.9981 | 0.994 | 0.035 | 0.04% | 0.15% | 4.23 | 13.99 | 1.08 | 2.87 | 3.47 s | check: Item and background are similar in colour, so edges may be soft |
| M_grey_concrete__bag_grey_small | 0.7159 | 0.809 | 0.297 | 0.32% | 39.22% | 11.62 | 36.17 | 2.48 | 40.45 | 9.62 s | good |
| M_grey_concrete__bag_navy_normal | 0.9938 | 0.986 | 0.083 | 0.02% | 0.60% | 5.61 | 15.08 | 1.55 | 5.08 | 6.15 s | good |
| M_grey_concrete__bag_yellow_normal | 0.9980 | 0.999 | 0.068 | 0.15% | 0.05% | 4.12 | 10.52 | 0.78 | 4.04 | 5.96 s | good |
| M_grey_concrete__jacket_beige_normal | 0.9977 | 0.874 | 0.061 | 0.14% | 0.08% | 4.75 | 16.03 | 1.64 | 5.61 | 4.19 s | good |
| M_grey_concrete__jacket_grey_normal | 0.9969 | 0.868 | 0.074 | 0.23% | 0.09% | 4.99 | 17.31 | 2.13 | 7.07 | 3.69 s | good |
| M_grey_concrete__tee_black_normal | 0.9976 | 0.999 | 0.072 | 0.02% | 0.22% | 5.82 | 16.48 | 1.10 | 3.96 | 4.49 s | good |
| M_grey_concrete__tee_patterned_normal | 0.9980 | 0.999 | 0.063 | 0.02% | 0.18% | 5.07 | 14.07 | 0.89 | 3.04 | 3.58 s | good |
| M_grey_concrete__tee_red_normal | 0.9992 | 1.000 | 0.047 | 0.04% | 0.04% | 3.43 | 9.31 | 0.36 | 1.33 | 3.72 s | good |
| M_grey_concrete__tee_white_closeup | 0.0002 | 0.997 | 0.851 | 99.97% | 56.48% | 36.44 | 48.57 | 0.33 | 4313.29 | 5.61 s | check: Item and background are similar in colour, so edges may be soft |
| M_grey_concrete__trousers_pink_normal | 0.9977 | 0.975 | 0.086 | 0.17% | 0.06% | 6.54 | 18.85 | 2.00 | 7.36 | 4.49 s | good |
| M_grey_concrete__trousers_white_normal | 0.9977 | 0.972 | 0.086 | 0.19% | 0.04% | 5.16 | 15.84 | 2.12 | 8.15 | 4.66 s | good |
| M_grey_towel__bag_grey_small | 0.9824 | 0.991 | 0.131 | 0.10% | 1.69% | 6.06 | 17.03 | 1.20 | 3.90 | 9.67 s | check: Item and background are similar in colour, so edges may be soft |
| M_grey_towel__bag_navy_normal | 0.9964 | 1.000 | 0.054 | 0.00% | 0.36% | 4.00 | 11.65 | 0.69 | 2.62 | 6.30 s | good |
| M_grey_towel__bag_yellow_normal | 0.9994 | 1.000 | 0.039 | 0.04% | 0.02% | 3.67 | 9.48 | 0.24 | 1.33 | 5.98 s | good |
| M_grey_towel__jacket_beige_normal | 0.9975 | 0.874 | 0.064 | 0.17% | 0.08% | 4.68 | 13.96 | 1.77 | 5.84 | 3.76 s | good |
| M_grey_towel__jacket_grey_closeup | 0.9968 | 0.731 | 0.130 | 0.23% | 0.09% | 5.44 | 16.63 | 4.52 | 15.74 | 4.16 s | good |
| M_grey_towel__jacket_grey_normal | 0.9964 | 0.851 | 0.081 | 0.28% | 0.08% | 5.16 | 16.36 | 2.46 | 7.67 | 4.15 s | good |
| M_grey_towel__tee_black_normal | 0.9987 | 1.000 | 0.047 | 0.00% | 0.13% | 4.05 | 12.33 | 0.52 | 2.11 | 3.88 s | good |
| M_grey_towel__tee_patterned_normal | 0.9990 | 1.000 | 0.023 | 0.00% | 0.09% | 2.33 | 8.41 | 0.21 | 1.03 | 4.77 s | good |
| M_grey_towel__tee_red_normal | 0.9992 | 1.000 | 0.021 | 0.00% | 0.08% | 2.09 | 6.98 | 0.16 | 0.77 | 4.58 s | good |
| M_grey_towel__trousers_pink_normal | 0.9981 | 0.985 | 0.081 | 0.14% | 0.05% | 5.91 | 13.87 | 1.67 | 5.86 | 5.42 s | good |
| M_grey_towel__trousers_white_normal | 0.9964 | 0.948 | 0.112 | 0.33% | 0.04% | 6.16 | 15.98 | 3.22 | 11.09 | 4.83 s | good |
| M_light_wood__bag_beige_normal | 0.9992 | 1.000 | 0.041 | 0.03% | 0.05% | 2.98 | 8.01 | 0.30 | 1.85 | 5.56 s | good |
| M_light_wood__bag_grey_normal | 0.9992 | 1.000 | 0.053 | 0.05% | 0.04% | 3.25 | 9.41 | 0.44 | 2.63 | 5.18 s | good |
| M_light_wood__bag_navy_small | 0.9974 | 1.000 | 0.065 | 0.21% | 0.05% | 6.69 | 24.32 | 0.24 | 1.54 | 6.57 s | good |
| M_light_wood__jacket_navy_closeup | 0.9968 | 0.781 | 0.122 | 0.23% | 0.09% | 8.62 | 26.56 | 4.25 | 15.27 | 5.17 s | good |
| M_light_wood__jacket_pink_normal | 0.9981 | 0.880 | 0.054 | 0.04% | 0.15% | 5.42 | 19.50 | 1.47 | 5.46 | 5.92 s | good |
| M_light_wood__jacket_white_normal | 0.9980 | 0.880 | 0.055 | 0.02% | 0.19% | 3.55 | 11.35 | 1.46 | 5.47 | 6.33 s | good |
| M_light_wood__tee_navy_normal | 0.9993 | 0.999 | 0.065 | 0.02% | 0.05% | 6.72 | 20.31 | 0.70 | 2.72 | 5.47 s | good |
| M_light_wood__tee_white_closeup | 0.0001 | 1.000 | 0.858 | 99.99% | 56.49% | 44.88 | 54.66 | 0.05 | 4313.22 | 7.59 s | good |
| M_light_wood__tee_yellow_normal | 0.9997 | 1.000 | 0.017 | 0.01% | 0.02% | 1.46 | 3.49 | 0.07 | 0.26 | 4.81 s | good |
| M_light_wood__trousers_black_normal | 0.9990 | 0.996 | 0.068 | 0.07% | 0.03% | 7.88 | 22.03 | 1.22 | 4.61 | 4.12 s | good |
| M_light_wood__trousers_patterned_normal | 0.9994 | 0.995 | 0.039 | 0.05% | 0.01% | 3.25 | 10.06 | 0.50 | 1.23 | 4.43 s | good |
| M_light_wood__trousers_red_normal | 0.9989 | 0.994 | 0.040 | 0.03% | 0.08% | 4.48 | 11.51 | 0.50 | 1.72 | 4.36 s | good |
| M_marble__bag_beige_small | 0.0223 | 0.000 | 0.573 | 0.00% | 4387.66% | 19.72 | 34.75 | 6.20 | 4194.42 | 8.72 s | check: The item fills almost the whole frame |
| M_marble__bag_navy_normal | 0.9980 | 1.000 | 0.019 | 0.01% | 0.19% | 2.20 | 6.72 | 0.18 | 0.77 | 8.60 s | good |
| M_marble__bag_yellow_normal | 0.9962 | 0.998 | 0.072 | 0.13% | 0.25% | 4.48 | 11.26 | 1.13 | 4.14 | 10.77 s | good |
| M_marble__jacket_beige_closeup | 0.9976 | 0.789 | 0.106 | 0.15% | 0.09% | 4.43 | 12.73 | 3.65 | 13.19 | 3.36 s | good |
| M_marble__jacket_beige_normal | 0.9974 | 0.875 | 0.065 | 0.18% | 0.08% | 4.75 | 14.25 | 1.86 | 6.09 | 3.65 s | good |
| M_marble__jacket_grey_normal | 0.9965 | 0.867 | 0.080 | 0.27% | 0.08% | 5.19 | 16.23 | 2.49 | 7.52 | 4.76 s | good |
| M_marble__tee_black_normal | 0.9986 | 1.000 | 0.044 | 0.00% | 0.14% | 3.55 | 10.81 | 0.47 | 1.90 | 4.07 s | good |
| M_marble__tee_patterned_normal | 0.9990 | 1.000 | 0.022 | 0.00% | 0.10% | 1.99 | 7.36 | 0.26 | 1.18 | 4.86 s | good |
| M_marble__tee_red_normal | 0.9979 | 0.999 | 0.057 | 0.00% | 0.21% | 3.94 | 12.17 | 0.79 | 3.05 | 4.39 s | good |
| M_marble__trousers_pink_normal | 0.9973 | 0.987 | 0.101 | 0.15% | 0.12% | 7.03 | 18.14 | 2.32 | 7.73 | 4.89 s | good |
| M_marble__trousers_white_normal | 0.9972 | 0.983 | 0.096 | 0.24% | 0.04% | 5.40 | 13.20 | 2.35 | 8.54 | 3.36 s | good |
| M_navy_bedding__bag_navy_small | 0.7207 | 0.811 | 0.286 | 0.01% | 38.73% | 21.83 | 63.33 | 2.37 | 39.88 | 10.35 s | check: Some background may be left between parts of the item |
| M_navy_bedding__bag_pink_normal | 0.9982 | 1.000 | 0.026 | 0.00% | 0.18% | 3.35 | 7.88 | 0.12 | 1.02 | 6.00 s | good |
| M_navy_bedding__bag_white_normal | 0.9977 | 1.000 | 0.030 | 0.01% | 0.22% | 2.97 | 7.31 | 0.19 | 1.42 | 5.34 s | good |
| M_navy_bedding__jacket_black_normal | 0.9948 | 0.824 | 0.123 | 0.31% | 0.20% | 9.04 | 27.66 | 3.69 | 11.48 | 3.59 s | good |
| M_navy_bedding__jacket_navy_closeup | 0.9966 | 0.755 | 0.140 | 0.25% | 0.09% | 10.52 | 30.09 | 4.80 | 16.37 | 3.92 s | good |
| M_navy_bedding__jacket_patterned_normal | 0.9959 | 0.880 | 0.082 | 0.33% | 0.08% | 8.47 | 33.20 | 2.59 | 7.81 | 3.22 s | good |
| M_navy_bedding__jacket_red_normal | 0.9983 | 0.882 | 0.048 | 0.06% | 0.11% | 5.60 | 22.02 | 1.34 | 4.97 | 3.14 s | good |
| M_navy_bedding__tee_beige_normal | 0.9997 | 1.000 | 0.031 | 0.03% | 0.00% | 1.76 | 3.67 | 0.15 | 0.29 | 3.44 s | good |
| M_navy_bedding__tee_grey_normal | 0.9996 | 1.000 | 0.035 | 0.03% | 0.01% | 1.89 | 4.98 | 0.23 | 0.71 | 2.99 s | good |
| M_navy_bedding__tee_white_closeup | 0.9997 | 0.999 | 0.032 | 0.01% | 0.02% | 1.65 | 4.65 | 0.23 | 3.16 | 6.67 s | good |
| M_navy_bedding__trousers_navy_normal | 0.9988 | 0.992 | 0.153 | 0.01% | 0.11% | 15.00 | 35.23 | 4.31 | 16.64 | 3.40 s | good |
| M_navy_bedding__trousers_yellow_normal | 0.9992 | 0.995 | 0.038 | 0.05% | 0.02% | 3.90 | 10.57 | 0.55 | 1.94 | 3.16 s | good |
| M_pink_carpet__bag_pink_normal | 0.7167 | 0.737 | 0.315 | 0.08% | 39.41% | 22.67 | 71.54 | 8.94 | 244.78 | 4.56 s | check: Item and background are similar in colour, so edges may be soft |
| M_pink_carpet__bag_white_normal | 0.9960 | 0.989 | 0.077 | 0.06% | 0.34% | 5.61 | 16.13 | 1.43 | 5.01 | 4.48 s | good |
| M_pink_carpet__jacket_black_normal | 0.9958 | 0.862 | 0.094 | 0.01% | 0.41% | 9.31 | 28.51 | 2.64 | 8.82 | 3.73 s | good |
| M_pink_carpet__jacket_patterned_normal | 0.9945 | 0.822 | 0.105 | 0.28% | 0.26% | 11.40 | 38.07 | 3.28 | 10.11 | 3.22 s | good |
| M_pink_carpet__jacket_pink_closeup | 0.9912 | 0.723 | 0.140 | 0.14% | 0.75% | 9.84 | 38.30 | 4.02 | 31.54 | 3.14 s | good |
| M_pink_carpet__jacket_red_normal | 0.9965 | 0.873 | 0.095 | 0.26% | 0.09% | 9.82 | 32.41 | 2.40 | 8.56 | 3.39 s | good |
| M_pink_carpet__tee_beige_normal | 0.9940 | 0.930 | 0.124 | 0.02% | 0.59% | 6.39 | 22.73 | 3.95 | 8.37 | 2.92 s | check: Item and background are similar in colour, so edges may be soft |
| M_pink_carpet__tee_grey_normal | 0.9937 | 0.903 | 0.124 | 0.01% | 0.62% | 6.98 | 25.00 | 3.97 | 8.22 | 3.27 s | good |
| M_pink_carpet__trousers_navy_normal | 0.9957 | 0.959 | 0.086 | 0.01% | 0.42% | 6.29 | 19.39 | 3.00 | 7.59 | 3.53 s | good |
| M_pink_carpet__trousers_yellow_normal | 0.9961 | 0.954 | 0.086 | 0.04% | 0.35% | 6.15 | 16.53 | 2.90 | 7.26 | 3.89 s | good |
| M_red_blanket__bag_beige_normal | 0.9987 | 0.999 | 0.046 | 0.02% | 0.10% | 3.32 | 8.70 | 0.36 | 2.09 | 5.47 s | good |
| M_red_blanket__bag_grey_normal | 0.9953 | 0.987 | 0.067 | 0.01% | 0.46% | 3.98 | 10.90 | 0.95 | 3.67 | 5.22 s | good |
| M_red_blanket__jacket_pink_normal | 0.9980 | 0.879 | 0.055 | 0.10% | 0.09% | 6.08 | 21.91 | 1.52 | 5.13 | 3.10 s | good |
| M_red_blanket__jacket_red_closeup | 0.9894 | 0.697 | 0.161 | 0.15% | 0.93% | 13.87 | 61.95 | 4.15 | 36.88 | 3.54 s | check: Some background may be left between parts of the item |
| M_red_blanket__jacket_white_normal | 0.9983 | 0.881 | 0.050 | 0.03% | 0.15% | 3.34 | 11.10 | 1.38 | 5.12 | 2.94 s | good |
| M_red_blanket__tee_navy_normal | 0.9982 | 1.000 | 0.057 | 0.00% | 0.18% | 6.07 | 16.12 | 0.74 | 2.78 | 3.08 s | good |
| M_red_blanket__tee_white_closeup | 0.1842 | 0.353 | 0.846 | 71.18% | 56.47% | 56.74 | 86.11 | 3.16 | 3547.27 | 7.74 s | good |
| M_red_blanket__tee_yellow_normal | 0.9995 | 1.000 | 0.039 | 0.04% | 0.01% | 2.44 | 5.93 | 0.25 | 0.93 | 3.24 s | good |
| M_red_blanket__trousers_black_normal | 0.9976 | 0.988 | 0.064 | 0.01% | 0.23% | 5.53 | 16.78 | 1.35 | 5.01 | 3.23 s | good |
| M_red_blanket__trousers_patterned_normal | 0.9334 | 0.754 | 0.250 | 0.01% | 7.12% | 21.30 | 81.91 | 9.39 | 101.70 | 4.01 s | good |
| M_red_blanket__trousers_red_normal | 0.0244 | 0.030 | 0.493 | 97.54% | 0.60% | 40.73 | 89.83 | 19.28 | 1360.31 | 12.01 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_plaster__bag_black_normal | 0.9980 | 1.000 | 0.021 | 0.04% | 0.16% | 1.72 | 7.05 | 0.19 | 0.97 | 6.00 s | good |
| M_white_plaster__bag_patterned_normal | 0.9987 | 1.000 | 0.012 | 0.00% | 0.13% | 1.67 | 6.40 | 0.08 | 0.46 | 6.40 s | good |
| M_white_plaster__bag_red_normal | 0.9982 | 1.000 | 0.014 | 0.00% | 0.18% | 2.83 | 9.03 | 0.11 | 0.62 | 6.57 s | good |
| M_white_plaster__bag_white_small | 0.7088 | 0.792 | 0.336 | 0.22% | 40.79% | 16.90 | 49.17 | 3.60 | 41.73 | 12.40 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_plaster__jacket_navy_normal | 0.9965 | 0.881 | 0.078 | 0.08% | 0.27% | 9.18 | 30.14 | 2.01 | 7.35 | 5.28 s | good |
| M_white_plaster__jacket_white_closeup | 0.9936 | 0.746 | 0.135 | 0.16% | 0.49% | 7.45 | 26.24 | 4.16 | 25.61 | 6.57 s | check: Some background may be left between parts of the item |
| M_white_plaster__jacket_yellow_normal | 0.9972 | 0.880 | 0.074 | 0.19% | 0.09% | 6.84 | 26.93 | 1.91 | 6.48 | 4.60 s | good |
| M_white_plaster__tee_pink_normal | 0.9970 | 0.999 | 0.087 | 0.00% | 0.30% | 6.22 | 21.48 | 1.62 | 5.27 | 3.48 s | good |
| M_white_plaster__tee_white_normal | 0.9892 | 0.727 | 0.220 | 0.06% | 1.03% | 11.17 | 33.92 | 8.66 | 18.34 | 4.94 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_plaster__trousers_beige_normal | 0.9956 | 0.994 | 0.093 | 0.00% | 0.44% | 5.24 | 14.84 | 3.24 | 9.40 | 4.10 s | good |
| M_white_plaster__trousers_grey_normal | 0.9978 | 0.995 | 0.053 | 0.00% | 0.22% | 3.34 | 9.86 | 1.28 | 4.90 | 4.45 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_sheet__bag_navy_normal | 0.9981 | 1.000 | 0.018 | 0.02% | 0.17% | 2.51 | 8.08 | 0.14 | 0.71 | 5.60 s | good |
| M_white_sheet__bag_white_small | 0.7112 | 0.805 | 0.306 | 0.10% | 40.47% | 16.36 | 53.11 | 3.09 | 40.74 | 5.57 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_sheet__bag_yellow_normal | 0.9966 | 1.000 | 0.029 | 0.01% | 0.33% | 3.54 | 10.11 | 0.33 | 1.59 | 7.96 s | good |
| M_white_sheet__jacket_beige_normal | 0.9954 | 0.848 | 0.118 | 0.38% | 0.08% | 8.74 | 26.71 | 3.37 | 9.97 | 3.62 s | check: Some background may be left between parts of the item |
| M_white_sheet__jacket_grey_normal | 0.9947 | 0.844 | 0.133 | 0.38% | 0.16% | 9.77 | 29.61 | 3.99 | 12.39 | 4.68 s | check: Some background may be left between parts of the item |
| M_white_sheet__jacket_white_closeup | 0.2431 | 0.319 | 0.352 | 75.67% | 0.05% | 22.45 | 61.57 | 13.64 | 2107.15 | 9.29 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_sheet__tee_black_closeup | 0.0002 | 0.853 | 0.858 | 99.96% | 53.25% | 51.85 | 64.96 | 0.59 | 4222.83 | 8.03 s | good |
| M_white_sheet__tee_black_normal | 0.9985 | 1.000 | 0.043 | 0.00% | 0.15% | 3.75 | 10.83 | 0.44 | 1.96 | 5.87 s | good |
| M_white_sheet__tee_patterned_normal | 0.9981 | 1.000 | 0.048 | 0.00% | 0.19% | 5.54 | 13.92 | 0.56 | 2.47 | 3.55 s | good |
| M_white_sheet__tee_red_normal | 0.9988 | 1.000 | 0.022 | 0.00% | 0.12% | 2.39 | 8.99 | 0.23 | 1.22 | 3.07 s | good |
| M_white_sheet__trousers_pink_normal | 0.9962 | 0.995 | 0.098 | 0.00% | 0.38% | 8.08 | 24.11 | 2.66 | 8.86 | 3.68 s | good |
| M_white_sheet__trousers_white_normal | 0.9854 | 0.749 | 0.242 | 0.09% | 1.39% | 13.27 | 41.28 | 11.84 | 29.62 | 4.96 s | check: Item and background are similar in colour, so edges may be soft |
| X_000__tee_normal | 0.9922 | 0.934 | 0.179 | 0.03% | 0.76% | 5.69 | 17.11 | 6.12 | 15.55 | 7.10 s | check: Item and background are similar in colour, so edges may be soft |
| X_001__tee_normal | 0.9944 | 0.970 | 0.172 | 0.06% | 0.50% | 8.70 | 23.00 | 4.80 | 13.58 | 6.32 s | good |
| X_002__trousers_closeup | 0.0004 | 0.771 | 0.722 | 99.96% | 7.24% | 27.03 | 45.97 | 5.11 | 3430.21 | 15.20 s | good |
| X_003__trousers_normal | 0.9988 | 0.994 | 0.041 | 0.08% | 0.04% | 5.36 | 13.88 | 0.63 | 2.25 | 7.14 s | good |
| X_004__tee_normal | 0.9992 | 0.999 | 0.108 | 0.04% | 0.04% | 8.99 | 21.84 | 1.84 | 7.44 | 5.17 s | good |
| X_005__tee_small | 0.9021 | 0.720 | 0.196 | 0.05% | 10.79% | 9.64 | 43.73 | 2.70 | 20.56 | 9.13 s | good |
| X_006__bag_small | 0.9799 | 0.965 | 0.134 | 0.64% | 1.40% | 7.47 | 25.63 | 1.14 | 3.66 | 7.72 s | good |
| X_007__bag_normal | 0.9965 | 1.000 | 0.124 | 0.02% | 0.33% | 9.46 | 26.32 | 2.14 | 9.04 | 9.64 s | good |
| X_008__jacket_normal | 0.9963 | 0.875 | 0.087 | 0.31% | 0.06% | 4.81 | 15.83 | 2.63 | 7.90 | 3.92 s | good |
| X_009__tee_closeup | 0.0010 | 0.902 | 0.841 | 99.85% | 56.20% | 45.33 | 63.74 | 0.48 | 4303.10 | 8.56 s | good |
| X_010__trousers_small | 0.9796 | 0.900 | 0.217 | 0.69% | 1.37% | 11.34 | 26.54 | 3.66 | 10.16 | 7.80 s | check: Item and background are similar in colour, so edges may be soft |
| X_011__jacket_normal | 0.9959 | 0.873 | 0.086 | 0.31% | 0.09% | 5.45 | 19.58 | 2.81 | 8.48 | 4.75 s | good |
| X_012__bag_normal | 0.9969 | 1.000 | 0.087 | 0.12% | 0.19% | 5.26 | 13.48 | 1.28 | 5.65 | 7.68 s | good |
| X_013__bag_normal | 0.9904 | 0.940 | 0.206 | 0.11% | 0.87% | 7.94 | 17.02 | 6.13 | 20.47 | 7.62 s | check: Item and background are similar in colour, so edges may be soft |
| X_014__jacket_closeup | 0.9923 | 0.715 | 0.142 | 0.21% | 0.57% | 6.56 | 20.26 | 4.46 | 28.46 | 5.82 s | good |
| X_015__trousers_closeup | 0.0001 | 0.761 | 0.681 | 99.99% | 7.15% | 17.63 | 37.18 | 6.42 | 3426.04 | 10.94 s | good |
| X_016__jacket_normal | 0.9959 | 0.898 | 0.086 | 0.34% | 0.07% | 11.22 | 46.20 | 2.84 | 8.42 | 3.98 s | good |
| X_017__tee_normal | 0.9956 | 0.995 | 0.110 | 0.00% | 0.44% | 4.58 | 11.95 | 2.67 | 8.05 | 5.83 s | good |
| X_018__trousers_normal | 0.9923 | 0.953 | 0.180 | 0.11% | 0.67% | 10.23 | 28.50 | 7.73 | 20.14 | 6.73 s | check: Item and background are similar in colour, so edges may be soft |
| X_019__bag_normal | 0.7196 | 0.799 | 0.298 | 0.19% | 38.70% | 19.64 | 61.17 | 8.52 | 244.77 | 7.24 s | check: Item and background are similar in colour, so edges may be soft |
| X_020__jacket_closeup | 0.9956 | 0.684 | 0.162 | 0.23% | 0.21% | 7.07 | 19.21 | 5.38 | 19.11 | 5.00 s | good |
| X_021__trousers_normal | 0.9817 | 0.865 | 0.212 | 0.01% | 1.85% | 15.08 | 54.49 | 8.76 | 36.83 | 4.24 s | good |
| X_022__jacket_normal | 0.9942 | 0.837 | 0.115 | 0.33% | 0.25% | 6.21 | 17.25 | 3.85 | 11.14 | 4.40 s | good |
| X_024__jacket_normal | 0.9955 | 0.862 | 0.099 | 0.40% | 0.06% | 4.73 | 13.51 | 3.10 | 9.18 | 5.62 s | check: Some background may be left between parts of the item |
| X_025__bag_normal | 0.9863 | 0.861 | 0.134 | 0.01% | 1.38% | 9.63 | 30.51 | 3.45 | 12.20 | 6.28 s | check: Item and background are similar in colour, so edges may be soft |
| X_026__jacket_closeup | 0.9966 | 0.757 | 0.126 | 0.17% | 0.17% | 7.42 | 20.75 | 4.03 | 15.80 | 4.08 s | good |
| X_027__trousers_closeup | 0.9322 | 0.542 | 0.332 | 0.01% | 7.26% | 11.23 | 34.14 | 8.44 | 236.50 | 9.99 s | good |
| X_028__bag_closeup | 0.9962 | 0.972 | 0.074 | 0.06% | 0.33% | 3.77 | 8.97 | 1.19 | 11.28 | 6.30 s | good |
| X_029__trousers_normal | 0.9920 | 0.941 | 0.158 | 0.06% | 0.74% | 2.70 | 6.92 | 7.17 | 18.84 | 5.02 s | check: Item and background are similar in colour, so edges may be soft |
| X_030__trousers_normal | 0.9882 | 0.869 | 0.201 | 0.04% | 1.15% | 12.70 | 37.38 | 7.01 | 27.87 | 4.23 s | check: Item and background are similar in colour, so edges may be soft |
| X_031__trousers_normal | 0.9911 | 0.940 | 0.184 | 0.01% | 0.89% | 9.64 | 22.51 | 9.20 | 24.42 | 4.68 s | check: Item and background are similar in colour, so edges may be soft |
| X_032__jacket_closeup | 0.9966 | 0.713 | 0.126 | 0.22% | 0.12% | 11.09 | 38.85 | 4.23 | 15.61 | 4.91 s | good |
| X_033__trousers_normal | 0.9966 | 0.993 | 0.080 | 0.03% | 0.31% | 3.44 | 11.24 | 2.55 | 7.10 | 5.50 s | check: Item and background are similar in colour, so edges may be soft |
| X_034__trousers_normal | 0.9922 | 0.943 | 0.185 | 0.08% | 0.71% | 7.71 | 20.88 | 8.25 | 20.39 | 4.72 s | check: Item and background are similar in colour, so edges may be soft |
| X_035__jacket_normal | 0.9941 | 0.833 | 0.130 | 0.40% | 0.19% | 7.07 | 21.00 | 4.05 | 13.06 | 3.88 s | good |
| X_036__jacket_closeup | 0.9824 | 0.643 | 0.157 | 0.05% | 1.74% | 10.46 | 81.47 | 4.01 | 59.56 | 6.76 s | good |
| X_037__bag_small | 0.7126 | 0.801 | 0.290 | 0.15% | 40.11% | 13.74 | 44.11 | 2.70 | 40.28 | 7.40 s | check: Item and background are similar in colour, so edges may be soft |
| X_038__bag_small | 0.7127 | 0.799 | 0.294 | 0.11% | 40.15% | 15.21 | 50.90 | 2.85 | 40.36 | 11.00 s | check: Item and background are similar in colour, so edges may be soft |
| X_039__trousers_small | 0.9271 | 0.768 | 0.264 | 0.13% | 7.73% | 12.58 | 41.64 | 4.71 | 20.96 | 10.57 s | check: Item and background are similar in colour, so edges may be soft |
| X_040__tee_small | 0.9948 | 0.999 | 0.055 | 0.08% | 0.44% | 5.16 | 14.10 | 0.33 | 1.14 | 6.22 s | good |
| X_041__tee_normal | 0.9986 | 1.000 | 0.040 | 0.00% | 0.14% | 3.36 | 10.10 | 0.37 | 1.68 | 5.18 s | good |
| X_042__tee_normal | 0.9986 | 1.000 | 0.030 | 0.02% | 0.12% | 3.22 | 13.26 | 0.40 | 1.66 | 4.46 s | check: Item and background are similar in colour, so edges may be soft |
| X_043__jacket_closeup | 0.9975 | 0.773 | 0.112 | 0.16% | 0.09% | 4.40 | 12.02 | 4.02 | 13.69 | 5.17 s | good |
| X_044__trousers_normal | 0.9971 | 0.996 | 0.082 | 0.00% | 0.29% | 5.18 | 11.84 | 2.01 | 7.05 | 3.92 s | good |
| X_045__trousers_closeup | 0.7448 | 0.240 | 0.428 | 0.02% | 34.24% | 22.98 | 49.08 | 11.71 | 1106.36 | 8.77 s | check: The item fills almost the whole frame |
| X_046__tee_closeup | 0.0002 | 0.985 | 0.793 | 99.97% | 56.39% | 26.78 | 49.19 | 1.73 | 4310.86 | 5.62 s | check: Item and background are similar in colour, so edges may be soft |
| X_047__tee_small | 0.9983 | 1.000 | 0.040 | 0.05% | 0.11% | 1.67 | 5.06 | 0.11 | 0.42 | 6.67 s | good |
| X_048__tee_normal | 0.9981 | 0.997 | 0.161 | 0.06% | 0.13% | 6.49 | 14.87 | 3.63 | 13.18 | 4.33 s | good |
| X_049__tee_closeup | 0.0546 | 0.642 | 0.706 | 91.46% | 56.49% | 30.14 | 44.67 | 2.77 | 4082.27 | 10.52 s | good |
| X_050__jacket_normal | 0.9949 | 0.847 | 0.122 | 0.43% | 0.09% | 7.65 | 24.31 | 3.62 | 11.83 | 6.19 s | good |
| X_051__tee_closeup | 0.0001 | 0.993 | 0.745 | 99.99% | 56.38% | 27.05 | 42.79 | 1.89 | 4308.89 | 10.97 s | check: Item and background are similar in colour, so edges may be soft |
| X_052__bag_normal | 0.9946 | 0.996 | 0.146 | 0.07% | 0.48% | 9.08 | 23.19 | 3.89 | 15.01 | 7.85 s | check: Item and background are similar in colour, so edges may be soft |
| X_053__jacket_small | 0.9982 | 0.992 | 0.031 | 0.10% | 0.08% | 3.04 | 12.15 | 0.14 | 0.84 | 6.46 s | good |
| X_054__jacket_normal | 0.9967 | 0.873 | 0.072 | 0.25% | 0.08% | 5.84 | 21.59 | 2.19 | 7.08 | 4.54 s | good |
| X_055__tee_normal | 0.9919 | 0.872 | 0.191 | 0.03% | 0.78% | 7.96 | 21.85 | 6.27 | 15.86 | 5.11 s | check: Item and background are similar in colour, so edges may be soft |
| X_056__trousers_normal | 0.9866 | 0.894 | 0.198 | 0.10% | 1.25% | 7.97 | 25.33 | 9.19 | 27.53 | 4.38 s | check: Item and background are similar in colour, so edges may be soft |
| X_058__trousers_closeup | 0.7675 | 0.611 | 0.281 | 0.00% | 30.29% | 17.69 | 54.92 | 7.32 | 971.88 | 6.51 s | check: The item fills almost the whole frame |
| X_059__bag_closeup | 0.9866 | 0.793 | 0.244 | 1.09% | 0.25% | 9.96 | 36.42 | 6.69 | 42.92 | 4.59 s | check: Item and background are similar in colour, so edges may be soft |
| X_060__trousers_normal | 0.9601 | 0.844 | 0.149 | 0.00% | 4.16% | 6.83 | 40.29 | 5.12 | 58.17 | 5.13 s | check: Item and background are similar in colour, so edges may be soft |
| X_061__tee_normal | 0.9958 | 0.904 | 0.215 | 0.06% | 0.37% | 17.32 | 38.34 | 6.13 | 19.13 | 4.05 s | check: Item and background are similar in colour, so edges may be soft |
| X_062__jacket_normal | 0.9964 | 0.872 | 0.074 | 0.28% | 0.08% | 5.62 | 17.77 | 2.22 | 7.46 | 5.12 s | good |
| X_063__bag_closeup | 0.9976 | 0.997 | 0.108 | 0.01% | 0.23% | 6.94 | 17.48 | 2.11 | 8.44 | 6.57 s | good |
| X_064__bag_normal | 0.9950 | 0.982 | 0.084 | 0.03% | 0.47% | 5.35 | 15.31 | 1.76 | 7.24 | 8.76 s | check: Item and background are similar in colour, so edges may be soft |
| X_065__bag_normal | 0.9896 | 0.936 | 0.088 | 0.00% | 1.05% | 5.47 | 14.83 | 3.18 | 7.23 | 11.23 s | good |
| X_066__trousers_small | 0.9853 | 0.919 | 0.178 | 0.75% | 0.72% | 10.17 | 24.73 | 2.74 | 7.93 | 7.40 s | check: Item and background are similar in colour, so edges may be soft |
| X_067__bag_normal | 0.9980 | 1.000 | 0.035 | 0.09% | 0.11% | 4.79 | 15.22 | 0.36 | 1.84 | 7.45 s | good |
| X_068__trousers_normal | 0.9977 | 0.985 | 0.065 | 0.01% | 0.22% | 4.02 | 10.48 | 1.45 | 4.32 | 5.01 s | good |
| X_069__jacket_small | 0.9942 | 0.982 | 0.074 | 0.54% | 0.04% | 3.80 | 14.07 | 0.57 | 1.99 | 5.59 s | good |
| X_070__tee_small | 0.9977 | 1.000 | 0.037 | 0.01% | 0.22% | 2.95 | 10.07 | 0.11 | 0.49 | 6.53 s | good |
| X_071__jacket_normal | 0.9985 | 0.881 | 0.047 | 0.07% | 0.08% | 3.17 | 10.10 | 1.30 | 4.40 | 3.99 s | good |
| X_072__bag_closeup | 0.9995 | 1.000 | 0.033 | 0.02% | 0.03% | 4.64 | 17.77 | 0.31 | 2.17 | 4.76 s | good |
| X_073__trousers_normal | 0.9943 | 0.955 | 0.149 | 0.03% | 0.54% | 4.65 | 12.84 | 5.26 | 17.08 | 4.08 s | check: Item and background are similar in colour, so edges may be soft |
| X_074__bag_normal | 0.9903 | 0.963 | 0.119 | 0.01% | 0.96% | 5.23 | 14.26 | 3.41 | 10.68 | 6.70 s | check: Item and background are similar in colour, so edges may be soft |
| X_075__jacket_normal | 0.9967 | 0.864 | 0.077 | 0.24% | 0.09% | 6.90 | 23.56 | 2.22 | 7.20 | 3.52 s | good |
| X_076__bag_normal | 0.9975 | 1.000 | 0.038 | 0.03% | 0.23% | 2.22 | 5.57 | 0.43 | 1.58 | 6.30 s | good |
| X_077__bag_small | 0.9959 | 1.000 | 0.032 | 0.09% | 0.33% | 2.54 | 8.97 | 0.12 | 0.52 | 6.07 s | good |
| X_078__tee_normal | 0.9975 | 0.989 | 0.222 | 0.09% | 0.16% | 15.97 | 35.31 | 6.17 | 20.14 | 4.70 s | check: Item and background are similar in colour, so edges may be soft |
| X_079__jacket_closeup | 0.9958 | 0.686 | 0.139 | 0.34% | 0.09% | 5.84 | 16.48 | 5.37 | 19.20 | 5.97 s | check: Some background may be left between parts of the item |
| X_080__tee_closeup | 0.0001 | 1.000 | 0.732 | 99.99% | 56.48% | 41.73 | 56.38 | 1.29 | 4308.07 | 8.22 s | good |
| X_081__bag_normal | 0.9026 | 0.767 | 0.082 | 0.02% | 10.77% | 3.70 | 10.80 | 8.38 | 67.29 | 4.16 s | check: Item and background are similar in colour, so edges may be soft |
| X_082__bag_small | 0.9964 | 1.000 | 0.069 | 0.30% | 0.06% | 4.12 | 11.79 | 0.27 | 1.34 | 7.98 s | good |
| X_083__bag_closeup | 0.9980 | 0.985 | 0.052 | 0.03% | 0.17% | 3.51 | 10.96 | 0.57 | 5.68 | 3.75 s | good |
| X_084__trousers_normal | 0.9990 | 0.996 | 0.062 | 0.09% | 0.01% | 5.73 | 18.26 | 0.95 | 3.27 | 3.47 s | check: Item and background are similar in colour, so edges may be soft |
| X_085__tee_small | 0.9943 | 0.997 | 0.070 | 0.40% | 0.17% | 3.90 | 13.43 | 0.50 | 1.77 | 6.17 s | good |
| X_086__jacket_normal | 0.9962 | 0.890 | 0.080 | 0.32% | 0.06% | 5.41 | 18.93 | 2.54 | 7.97 | 5.33 s | good |
| X_087__trousers_normal | 0.9930 | 0.887 | 0.201 | 0.02% | 0.69% | 9.95 | 20.81 | 7.09 | 24.77 | 4.75 s | check: Item and background are similar in colour, so edges may be soft |
| X_088__tee_normal | 0.9936 | 0.925 | 0.164 | 0.22% | 0.42% | 11.64 | 36.47 | 4.42 | 13.22 | 5.77 s | good |
| X_090__tee_normal | 0.9993 | 1.000 | 0.040 | 0.06% | 0.01% | 2.92 | 7.19 | 0.19 | 0.79 | 4.30 s | good |
| X_091__tee_normal | 0.9997 | 1.000 | 0.023 | 0.01% | 0.03% | 1.10 | 2.36 | 0.09 | 0.08 | 3.93 s | good |
| X_092__trousers_normal | 0.9965 | 0.969 | 0.104 | 0.20% | 0.15% | 5.55 | 19.77 | 3.39 | 11.59 | 4.19 s | check: Item and background are similar in colour, so edges may be soft |
| X_093__bag_normal | 0.9896 | 0.939 | 0.129 | 0.04% | 1.02% | 7.67 | 22.95 | 3.94 | 12.12 | 7.31 s | check: Item and background are similar in colour, so edges may be soft |
| X_094__bag_small | 0.9953 | 1.000 | 0.062 | 0.36% | 0.11% | 3.32 | 7.57 | 0.23 | 1.31 | 6.30 s | good |
| X_095__bag_normal | 0.7184 | 0.808 | 0.271 | 0.09% | 39.08% | 12.01 | 42.09 | 7.36 | 240.90 | 6.15 s | check: Item and background are similar in colour, so edges may be soft |
| X_096__jacket_small | 0.9963 | 0.980 | 0.057 | 0.36% | 0.01% | 3.68 | 10.28 | 0.37 | 1.43 | 7.19 s | good |
| X_097__trousers_normal | 0.9972 | 0.985 | 0.119 | 0.06% | 0.22% | 10.48 | 26.20 | 3.64 | 12.70 | 4.14 s | check: Item and background are similar in colour, so edges may be soft |
| X_098__trousers_closeup | 0.7832 | 0.749 | 0.269 | 0.01% | 27.67% | 10.87 | 34.69 | 6.78 | 891.84 | 6.57 s | check: The item fills almost the whole frame |
| X_099__tee_normal | 0.9899 | 0.860 | 0.177 | 0.01% | 1.01% | 8.00 | 24.25 | 6.28 | 15.38 | 4.04 s | check: Item and background are similar in colour, so edges may be soft |
| X_100__bag_closeup | 0.9996 | 1.000 | 0.044 | 0.02% | 0.02% | 2.68 | 8.64 | 0.50 | 2.61 | 4.38 s | good |
| X_101__trousers_closeup | 0.9334 | 0.599 | 0.300 | 0.02% | 7.12% | 13.63 | 48.60 | 7.61 | 231.47 | 7.97 s | check: Some background may be left between parts of the item |
| X_102__bag_normal | 0.9975 | 0.995 | 0.054 | 0.05% | 0.20% | 2.84 | 8.29 | 0.80 | 3.35 | 6.69 s | good |
| X_103__trousers_normal | 0.9936 | 0.963 | 0.129 | 0.03% | 0.61% | 4.94 | 15.39 | 5.49 | 15.59 | 5.04 s | check: Item and background are similar in colour, so edges may be soft |
| X_104__trousers_normal | 0.9969 | 0.982 | 0.164 | 0.07% | 0.24% | 15.49 | 36.57 | 5.29 | 18.44 | 4.85 s | check: Item and background are similar in colour, so edges may be soft |
| X_105__bag_normal | 0.9955 | 1.000 | 0.073 | 0.00% | 0.46% | 5.12 | 13.50 | 1.12 | 4.78 | 6.43 s | good |
| X_106__bag_normal | 0.9974 | 1.000 | 0.042 | 0.00% | 0.26% | 4.76 | 16.50 | 0.37 | 1.62 | 6.85 s | good |
| X_107__trousers_normal | 0.9971 | 0.973 | 0.074 | 0.01% | 0.29% | 4.14 | 11.51 | 2.04 | 6.67 | 4.24 s | good |
| X_108__tee_normal | 0.9946 | 0.915 | 0.170 | 0.03% | 0.51% | 9.22 | 23.30 | 5.06 | 14.11 | 4.68 s | check: Item and background are similar in colour, so edges may be soft |
| X_109__trousers_normal | 0.9984 | 0.989 | 0.070 | 0.13% | 0.02% | 7.63 | 21.05 | 1.25 | 5.02 | 3.64 s | good |
| X_110__bag_normal | 0.7182 | 0.785 | 0.304 | 0.16% | 39.01% | 19.19 | 57.24 | 8.88 | 245.36 | 9.82 s | check: Item and background are similar in colour, so edges may be soft |
| X_111__tee_closeup | 0.0000 | 0.976 | 0.729 | 100.00% | 56.33% | 39.52 | 58.38 | 1.79 | 4305.43 | 8.79 s | good |
| X_112__tee_closeup | 0.0872 | 0.686 | 0.696 | 86.35% | 56.48% | 37.46 | 80.74 | 2.95 | 3941.87 | 9.10 s | good |
| X_113__tee_normal | 0.9980 | 0.998 | 0.086 | 0.19% | 0.01% | 4.39 | 11.92 | 1.30 | 4.92 | 4.56 s | good |
| X_114__tee_normal | 0.9974 | 0.989 | 0.201 | 0.04% | 0.21% | 19.05 | 43.38 | 5.51 | 18.77 | 4.52 s | check: Item and background are similar in colour, so edges may be soft |
| X_115__bag_small | 0.9858 | 0.997 | 0.097 | 0.07% | 1.37% | 4.91 | 15.19 | 0.82 | 2.76 | 5.50 s | check: Item and background are similar in colour, so edges may be soft |
| X_116__jacket_small | 0.9985 | 0.993 | 0.027 | 0.11% | 0.04% | 4.87 | 20.37 | 0.13 | 0.78 | 7.04 s | good |
| X_117__jacket_small | 0.9979 | 0.989 | 0.039 | 0.20% | 0.01% | 2.91 | 9.50 | 0.20 | 0.93 | 7.03 s | good |
| X_118__bag_normal | 0.9931 | 0.992 | 0.100 | 0.01% | 0.68% | 4.10 | 10.11 | 2.20 | 7.53 | 6.92 s | check: Item and background are similar in colour, so edges may be soft |
| X_120__bag_normal | 0.9985 | 1.000 | 0.071 | 0.11% | 0.05% | 4.35 | 10.84 | 0.71 | 5.00 | 6.32 s | good |
| X_121__trousers_normal | 0.9988 | 0.995 | 0.049 | 0.01% | 0.12% | 2.91 | 7.66 | 0.62 | 2.07 | 4.30 s | good |
| X_122__tee_closeup | 0.0106 | 0.813 | 0.840 | 98.34% | 56.49% | 39.33 | 66.58 | 0.68 | 4277.10 | 8.16 s | good |
| X_123__jacket_normal | 0.9955 | 0.883 | 0.091 | 0.37% | 0.08% | 7.70 | 24.85 | 2.84 | 8.70 | 4.21 s | good |
| X_124__bag_normal | 0.9936 | 0.987 | 0.198 | 0.12% | 0.52% | 11.56 | 25.81 | 5.34 | 19.83 | 7.26 s | check: Item and background are similar in colour, so edges may be soft |
| X_125__trousers_normal | 0.9982 | 0.994 | 0.137 | 0.03% | 0.15% | 9.64 | 23.42 | 3.88 | 14.45 | 4.19 s | good |
| X_127__tee_normal | 0.9975 | 0.995 | 0.069 | 0.00% | 0.25% | 4.67 | 16.98 | 1.17 | 3.71 | 4.12 s | good |
| X_128__bag_normal | 0.9953 | 0.999 | 0.067 | 0.01% | 0.46% | 3.56 | 11.37 | 1.30 | 5.59 | 5.43 s | check: Item and background are similar in colour, so edges may be soft |
| X_129__jacket_normal | 0.9971 | 0.910 | 0.075 | 0.01% | 0.29% | 7.35 | 25.22 | 2.01 | 7.36 | 4.20 s | good |
| X_130__tee_normal | 0.9947 | 0.984 | 0.128 | 0.00% | 0.53% | 4.32 | 12.83 | 3.64 | 10.12 | 3.87 s | check: Item and background are similar in colour, so edges may be soft |
| X_131__jacket_normal | 0.9969 | 0.909 | 0.056 | 0.24% | 0.07% | 4.15 | 16.02 | 1.69 | 6.10 | 4.48 s | good |
| X_132__trousers_normal | 0.9844 | 0.931 | 0.146 | 0.06% | 1.52% | 10.79 | 25.59 | 4.31 | 31.61 | 3.86 s | check: Item and background are similar in colour, so edges may be soft |
| X_134__jacket_normal | 0.9958 | 0.867 | 0.098 | 0.29% | 0.13% | 6.50 | 20.90 | 3.11 | 9.68 | 3.47 s | good |
| X_135__trousers_small | 0.9984 | 1.000 | 0.032 | 0.02% | 0.14% | 7.91 | 26.99 | 0.13 | 0.44 | 5.80 s | good |
| X_136__jacket_normal | 0.9966 | 0.861 | 0.083 | 0.26% | 0.08% | 4.67 | 13.47 | 2.47 | 7.44 | 4.40 s | good |
| X_137__jacket_closeup | 0.9976 | 0.802 | 0.100 | 0.15% | 0.09% | 4.77 | 14.54 | 3.22 | 12.93 | 4.12 s | good |
| X_138__jacket_normal | 0.9966 | 0.909 | 0.069 | 0.27% | 0.07% | 6.19 | 22.83 | 2.16 | 7.08 | 4.69 s | good |
| X_139__trousers_closeup | 0.0000 | 0.770 | 0.713 | 100.00% | 7.19% | 28.95 | 46.86 | 5.36 | 3429.09 | 9.34 s | good |
| X_140__bag_normal | 0.9988 | 0.999 | 0.062 | 0.11% | 0.00% | 3.59 | 8.42 | 0.61 | 4.17 | 6.20 s | good |
| X_141__trousers_normal | 0.9931 | 0.939 | 0.160 | 0.01% | 0.68% | 7.56 | 19.61 | 6.43 | 17.71 | 3.80 s | check: Item and background are similar in colour, so edges may be soft |
| X_142__jacket_normal | 0.9980 | 0.881 | 0.057 | 0.12% | 0.08% | 4.06 | 12.49 | 1.50 | 5.09 | 3.46 s | good |
| X_143__bag_normal | 0.9975 | 0.999 | 0.047 | 0.04% | 0.21% | 3.90 | 11.47 | 0.54 | 2.05 | 5.68 s | good |
| X_144__tee_closeup | 0.0462 | 0.594 | 0.682 | 92.78% | 56.45% | 38.60 | 63.95 | 3.07 | 4117.27 | 8.01 s | good |
| X_145__jacket_closeup | 0.9963 | 0.706 | 0.142 | 0.28% | 0.09% | 6.33 | 18.72 | 4.71 | 17.36 | 5.68 s | good |
| X_146__bag_normal | 0.9856 | 0.887 | 0.199 | 0.25% | 1.21% | 8.87 | 23.89 | 6.09 | 20.22 | 7.12 s | check: Item and background are similar in colour, so edges may be soft |
| X_148__trousers_normal | 0.9987 | 0.992 | 0.172 | 0.06% | 0.07% | 15.07 | 34.13 | 5.36 | 20.43 | 3.33 s | check: Item and background are similar in colour, so edges may be soft |
| X_149__trousers_normal | 0.9986 | 0.994 | 0.109 | 0.01% | 0.14% | 6.17 | 13.61 | 2.41 | 9.06 | 3.78 s | good |
| X_150__bag_normal | 0.7196 | 0.797 | 0.315 | 0.16% | 38.74% | 20.50 | 57.79 | 8.88 | 245.77 | 7.19 s | check: Item and background are similar in colour, so edges may be soft |
| X_151__tee_small | 0.9942 | 1.000 | 0.083 | 0.22% | 0.36% | 4.40 | 13.51 | 0.49 | 1.92 | 5.32 s | good |
| X_152__trousers_normal | 0.9924 | 0.904 | 0.175 | 0.15% | 0.62% | 5.01 | 14.22 | 7.57 | 22.04 | 3.54 s | check: Item and background are similar in colour, so edges may be soft |
| X_153__jacket_normal | 0.9969 | 0.873 | 0.073 | 0.23% | 0.08% | 6.11 | 22.08 | 2.21 | 6.88 | 3.63 s | good |
| X_154__trousers_normal | 0.9953 | 0.993 | 0.136 | 0.01% | 0.46% | 6.31 | 15.39 | 4.90 | 17.15 | 3.99 s | check: Item and background are similar in colour, so edges may be soft |
| X_155__jacket_small | 0.9965 | 0.988 | 0.049 | 0.33% | 0.02% | 3.80 | 14.87 | 0.36 | 1.54 | 5.74 s | good |
| X_156__trousers_closeup | 0.7705 | 0.495 | 0.330 | 0.06% | 29.71% | 15.88 | 46.63 | 11.15 | 961.50 | 7.07 s | check: The item fills almost the whole frame |
| X_157__trousers_normal | 0.9906 | 0.826 | 0.179 | 0.22% | 0.72% | 9.35 | 30.72 | 8.12 | 19.17 | 3.20 s | good |
| X_158__bag_normal | 0.9966 | 0.999 | 0.084 | 0.06% | 0.28% | 2.89 | 7.82 | 1.38 | 5.66 | 10.35 s | check: Item and background are similar in colour, so edges may be soft |
| X_159__jacket_small | 0.9964 | 0.981 | 0.059 | 0.35% | 0.01% | 4.05 | 12.11 | 0.36 | 1.40 | 5.46 s | good |

## Methods compared (mean over scenes)

| Method | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% |
|---|---|---|---|---|---|---|---|
| new | 0.9125 | 0.896 | 0.151 | 6.25% | 19.24% | 8.95 | 23.79 |

**No cutout produced** (Apple's model found no subject; the app keeps these as originals and flags them): M_beige_carpet__bag_beige_small, M_dark_wood__tee_white_closeup, M_denim__bag_grey_small, M_denim__jacket_grey_closeup, M_floral_pattern__bag_navy_small, M_gingham__bag_grey_small, M_grey_concrete__jacket_grey_closeup, M_grey_towel__tee_black_closeup, M_marble__tee_black_closeup, M_pink_carpet__bag_pink_small, M_pink_carpet__tee_black_closeup, M_red_blanket__bag_red_small, M_white_plaster__tee_black_closeup, X_023__bag_small, X_057__tee_closeup, X_089__tee_closeup, X_119__trousers_small, X_126__tee_normal, X_133__tee_closeup, X_147__bag_closeup. Not included in the means above.

Peak memory of the whole benchmark process: 10475 MB.

No baseline yet; baseline_candidate.json can be committed as QA/baseline.json.
