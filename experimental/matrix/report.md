# Cutout quality report

Cutout network: BiRefNet Lite 1024 (Core ML, CPU), loaded in 9.8 s.

Network probe on M_beige_carpet__bag_beige_small: raw output -31.906 to 21.094, mean -10.979; item area 2.3%; one pass 2.96 s.

Generated 2026-11-29T03:18:02Z. Lower is better for errors; higher for IoU and boundary F.

## Shipping method by scene

| Scene | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% | Gradient | Connectivity | Time | Confidence |
|---|---|---|---|---|---|---|---|---|---|---|---|
| M_beige_carpet__bag_black_normal | 0.9861 | 0.850 | 0.131 | 0.07% | 1.34% | 10.38 | 25.77 | 4.53 | 9.49 | 7.19 s | good |
| M_beige_carpet__bag_patterned_normal | 0.9931 | 0.983 | 0.064 | 0.10% | 0.59% | 5.97 | 21.64 | 1.94 | 4.27 | 8.07 s | good |
| M_beige_carpet__bag_red_normal | 0.9919 | 0.951 | 0.068 | 0.08% | 0.74% | 5.84 | 20.99 | 2.40 | 4.71 | 6.65 s | good |
| M_beige_carpet__jacket_navy_normal | 0.9955 | 0.836 | 0.082 | 0.13% | 0.32% | 8.80 | 34.33 | 3.00 | 8.31 | 4.87 s | good |
| M_beige_carpet__jacket_yellow_normal | 0.9971 | 0.880 | 0.080 | 0.15% | 0.15% | 7.56 | 26.99 | 2.07 | 7.60 | 4.02 s | good |
| M_beige_carpet__tee_pink_normal | 0.9951 | 0.934 | 0.098 | 0.04% | 0.45% | 6.32 | 28.87 | 3.57 | 6.40 | 4.97 s | check: Item and background are similar in colour, so edges may be soft |
| M_beige_carpet__tee_white_normal | 0.9920 | 0.844 | 0.159 | 0.06% | 0.74% | 8.23 | 33.30 | 5.71 | 12.68 | 5.35 s | good |
| M_beige_carpet__trousers_beige_normal | 0.9689 | 0.771 | 0.251 | 0.09% | 3.12% | 11.04 | 40.61 | 10.61 | 53.56 | 4.03 s | check: Item and background are similar in colour, so edges may be soft |
| M_beige_carpet__trousers_grey_normal | 0.9742 | 0.790 | 0.219 | 0.06% | 2.59% | 10.18 | 40.05 | 10.06 | 42.84 | 4.79 s | check: Item and background are similar in colour, so edges may be soft |
| M_black_velvet__bag_beige_normal | 0.9971 | 1.000 | 0.038 | 0.00% | 0.29% | 2.89 | 8.62 | 0.44 | 2.24 | 5.84 s | good |
| M_black_velvet__bag_black_small | 0.7159 | 0.805 | 0.356 | 0.36% | 39.19% | 24.77 | 66.08 | 3.19 | 42.60 | 10.75 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_black_velvet__bag_grey_normal | 0.9988 | 1.000 | 0.036 | 0.02% | 0.10% | 2.57 | 7.83 | 0.22 | 1.39 | 5.63 s | good |
| M_black_velvet__jacket_black_closeup | 0.9966 | 0.789 | 0.142 | 0.27% | 0.07% | 9.59 | 27.74 | 3.65 | 15.58 | 4.79 s | good |
| M_black_velvet__jacket_pink_normal | 0.9980 | 0.880 | 0.053 | 0.03% | 0.17% | 5.24 | 19.11 | 1.46 | 5.45 | 3.94 s | good |
| M_black_velvet__jacket_white_normal | 0.9985 | 0.880 | 0.050 | 0.02% | 0.13% | 3.70 | 10.81 | 1.30 | 4.40 | 3.80 s | good |
| M_black_velvet__tee_navy_normal | 0.9978 | 0.998 | 0.088 | 0.00% | 0.22% | 6.81 | 19.46 | 1.09 | 4.44 | 4.64 s | good |
| M_black_velvet__tee_white_closeup | 0.9988 | 0.981 | 0.079 | 0.00% | 0.12% | 3.49 | 13.56 | 1.42 | 6.15 | 8.51 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_black_velvet__tee_yellow_normal | 0.9985 | 1.000 | 0.029 | 0.00% | 0.15% | 1.82 | 4.78 | 0.23 | 1.42 | 4.45 s | good |
| M_black_velvet__trousers_black_normal | 0.9969 | 0.981 | 0.257 | 0.08% | 0.23% | 19.77 | 40.78 | 10.47 | 32.84 | 3.22 s | check: Item and background are similar in colour, so edges may be soft |
| M_black_velvet__trousers_patterned_normal | 0.9996 | 0.994 | 0.031 | 0.01% | 0.03% | 2.83 | 8.69 | 0.33 | 0.57 | 4.84 s | good |
| M_black_velvet__trousers_red_normal | 0.9991 | 0.990 | 0.042 | 0.05% | 0.05% | 4.60 | 12.78 | 0.69 | 2.24 | 4.79 s | good |
| M_dark_wood__bag_navy_small | 0.9915 | 1.000 | 0.089 | 0.40% | 0.45% | 7.84 | 30.47 | 0.47 | 1.98 | 11.03 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_dark_wood__bag_pink_normal | 0.9992 | 1.000 | 0.045 | 0.06% | 0.02% | 3.93 | 9.19 | 0.34 | 2.13 | 6.63 s | good |
| M_dark_wood__bag_white_normal | 0.9993 | 1.000 | 0.042 | 0.05% | 0.01% | 3.07 | 7.46 | 0.30 | 1.95 | 6.67 s | good |
| M_dark_wood__jacket_black_normal | 0.9950 | 0.856 | 0.120 | 0.28% | 0.22% | 8.17 | 25.48 | 3.62 | 11.89 | 5.39 s | check: Item and background are similar in colour, so edges may be soft |
| M_dark_wood__jacket_navy_closeup | 0.9967 | 0.789 | 0.121 | 0.28% | 0.05% | 9.12 | 28.44 | 3.96 | 13.96 | 4.67 s | good |
| M_dark_wood__jacket_patterned_normal | 0.9952 | 0.861 | 0.095 | 0.36% | 0.11% | 9.11 | 33.59 | 3.18 | 8.95 | 3.57 s | good |
| M_dark_wood__jacket_red_normal | 0.9977 | 0.880 | 0.057 | 0.14% | 0.09% | 6.24 | 23.55 | 1.49 | 5.59 | 4.85 s | good |
| M_dark_wood__tee_beige_normal | 0.9995 | 1.000 | 0.041 | 0.05% | 0.00% | 1.90 | 4.60 | 0.27 | 1.04 | 3.83 s | good |
| M_dark_wood__tee_grey_normal | 0.9992 | 1.000 | 0.059 | 0.07% | 0.00% | 2.78 | 8.16 | 0.70 | 2.81 | 3.55 s | good |
| M_dark_wood__tee_white_closeup | 0.7520 | 0.244 | 0.298 | 0.74% | 32.00% | 12.71 | 45.22 | 5.66 | 851.40 | 8.03 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_dark_wood__trousers_navy_normal | 0.9982 | 0.996 | 0.082 | 0.00% | 0.18% | 7.15 | 17.07 | 1.55 | 5.03 | 3.49 s | good |
| M_dark_wood__trousers_yellow_normal | 0.9987 | 0.992 | 0.055 | 0.11% | 0.02% | 4.10 | 10.95 | 0.99 | 3.93 | 4.08 s | good |
| M_denim__bag_black_normal | 0.9956 | 0.993 | 0.058 | 0.00% | 0.44% | 4.84 | 14.59 | 0.91 | 3.08 | 10.66 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_denim__bag_patterned_normal | 0.9978 | 1.000 | 0.024 | 0.02% | 0.21% | 2.59 | 10.15 | 0.20 | 1.02 | 6.24 s | good |
| M_denim__bag_red_normal | 0.9989 | 1.000 | 0.018 | 0.01% | 0.10% | 3.19 | 9.29 | 0.08 | 0.50 | 6.32 s | good |
| M_denim__jacket_grey_closeup | 0.9977 | 0.810 | 0.103 | 0.18% | 0.05% | 5.45 | 17.38 | 3.42 | 11.62 | 9.01 s | good |
| M_denim__jacket_navy_normal | 0.9951 | 0.871 | 0.099 | 0.37% | 0.13% | 10.01 | 35.25 | 3.26 | 9.77 | 3.91 s | check: Item and background are similar in colour, so edges may be soft |
| M_denim__jacket_yellow_normal | 0.9984 | 0.884 | 0.046 | 0.07% | 0.09% | 5.54 | 23.39 | 1.27 | 4.60 | 3.81 s | good |
| M_denim__tee_pink_normal | 0.9996 | 1.000 | 0.025 | 0.02% | 0.02% | 2.36 | 7.31 | 0.13 | 0.41 | 4.96 s | good |
| M_denim__tee_white_normal | 0.9995 | 1.000 | 0.044 | 0.05% | 0.00% | 2.89 | 8.80 | 0.31 | 1.24 | 4.29 s | good |
| M_denim__trousers_beige_normal | 0.9989 | 0.996 | 0.049 | 0.07% | 0.03% | 3.53 | 9.31 | 0.81 | 3.06 | 4.18 s | good |
| M_denim__trousers_grey_normal | 0.9966 | 0.986 | 0.107 | 0.04% | 0.31% | 5.74 | 13.56 | 3.06 | 9.29 | 4.59 s | check: Item and background are similar in colour, so edges may be soft |
| M_floral_pattern__bag_pink_normal | 0.9994 | 1.000 | 0.026 | 0.03% | 0.03% | 3.02 | 7.84 | 0.13 | 1.00 | 7.02 s | good |
| M_floral_pattern__bag_white_normal | 0.9994 | 1.000 | 0.042 | 0.05% | 0.01% | 3.12 | 7.45 | 0.29 | 1.84 | 8.11 s | good |
| M_floral_pattern__jacket_black_normal | 0.9938 | 0.797 | 0.136 | 0.38% | 0.24% | 9.17 | 28.11 | 4.48 | 13.56 | 5.01 s | check: Item and background are similar in colour, so edges may be soft |
| M_floral_pattern__jacket_navy_closeup | 0.9961 | 0.709 | 0.127 | 0.34% | 0.05% | 9.82 | 30.35 | 4.76 | 17.57 | 7.65 s | good |
| M_floral_pattern__jacket_patterned_normal | 0.9960 | 0.884 | 0.072 | 0.32% | 0.08% | 7.37 | 29.83 | 2.50 | 7.52 | 5.50 s | good |
| M_floral_pattern__jacket_red_normal | 0.9978 | 0.882 | 0.055 | 0.14% | 0.08% | 6.08 | 23.51 | 1.42 | 5.43 | 4.84 s | good |
| M_floral_pattern__tee_beige_normal | 0.9996 | 1.000 | 0.039 | 0.04% | 0.00% | 1.91 | 4.49 | 0.22 | 0.71 | 4.09 s | good |
| M_floral_pattern__tee_grey_normal | 0.9993 | 1.000 | 0.058 | 0.06% | 0.00% | 2.80 | 8.10 | 0.62 | 2.65 | 3.79 s | good |
| M_floral_pattern__tee_white_closeup | 0.1691 | 0.003 | 0.499 | 72.04% | 65.39% | 24.38 | 55.57 | 10.13 | 3595.52 | 8.58 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_floral_pattern__trousers_navy_normal | 0.9985 | 0.993 | 0.086 | 0.02% | 0.13% | 8.44 | 23.14 | 1.86 | 6.81 | 3.85 s | good |
| M_floral_pattern__trousers_yellow_normal | 0.9988 | 0.990 | 0.051 | 0.10% | 0.02% | 3.92 | 10.99 | 0.92 | 3.73 | 3.52 s | good |
| M_gingham__bag_beige_normal | 0.9934 | 0.961 | 0.095 | 0.06% | 0.61% | 4.76 | 12.97 | 2.61 | 7.63 | 7.15 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__bag_grey_normal | 0.9922 | 0.942 | 0.116 | 0.06% | 0.72% | 5.32 | 15.57 | 3.42 | 10.34 | 6.31 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__jacket_grey_closeup | 0.9916 | 0.697 | 0.142 | 0.16% | 0.69% | 7.19 | 28.34 | 4.23 | 30.55 | 8.51 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_gingham__jacket_pink_normal | 0.9961 | 0.859 | 0.078 | 0.15% | 0.25% | 7.61 | 28.89 | 2.25 | 8.38 | 4.98 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__jacket_white_normal | 0.9962 | 0.855 | 0.074 | 0.10% | 0.28% | 5.45 | 24.25 | 2.10 | 8.11 | 4.48 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__tee_black_closeup | 0.0422 | 0.497 | 0.647 | 93.02% | 65.38% | 31.55 | 64.11 | 4.13 | 4133.65 | 10.48 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_gingham__tee_navy_normal | 0.9973 | 0.994 | 0.064 | 0.02% | 0.25% | 5.54 | 24.50 | 1.44 | 3.80 | 5.44 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__tee_yellow_normal | 0.9989 | 0.998 | 0.028 | 0.02% | 0.09% | 2.18 | 7.18 | 0.49 | 1.31 | 4.92 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_black_normal | 0.9977 | 0.997 | 0.050 | 0.04% | 0.19% | 4.04 | 16.72 | 1.36 | 3.89 | 4.12 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_patterned_normal | 0.9965 | 0.978 | 0.041 | 0.03% | 0.32% | 3.36 | 13.69 | 1.44 | 4.78 | 4.97 s | check: Item and background are similar in colour, so edges may be soft |
| M_gingham__trousers_red_normal | 0.9981 | 0.994 | 0.035 | 0.04% | 0.15% | 4.23 | 13.99 | 1.08 | 2.87 | 3.70 s | check: Item and background are similar in colour, so edges may be soft |
| M_grey_concrete__bag_grey_small | 0.7159 | 0.809 | 0.297 | 0.32% | 39.22% | 11.62 | 36.17 | 2.48 | 40.45 | 9.93 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_grey_concrete__bag_navy_normal | 0.9938 | 0.986 | 0.083 | 0.02% | 0.60% | 5.61 | 15.08 | 1.55 | 5.08 | 7.29 s | good |
| M_grey_concrete__bag_yellow_normal | 0.9980 | 0.999 | 0.068 | 0.15% | 0.05% | 4.12 | 10.52 | 0.78 | 4.04 | 7.75 s | good |
| M_grey_concrete__jacket_beige_normal | 0.9977 | 0.874 | 0.061 | 0.14% | 0.08% | 4.75 | 16.03 | 1.64 | 5.61 | 5.72 s | good |
| M_grey_concrete__jacket_grey_closeup | 0.9976 | 0.806 | 0.103 | 0.18% | 0.05% | 5.16 | 16.72 | 3.42 | 11.81 | 4.34 s | good |
| M_grey_concrete__jacket_grey_normal | 0.9969 | 0.868 | 0.074 | 0.23% | 0.09% | 4.99 | 17.31 | 2.13 | 7.07 | 4.67 s | good |
| M_grey_concrete__tee_black_normal | 0.9976 | 0.999 | 0.072 | 0.02% | 0.22% | 5.82 | 16.48 | 1.10 | 3.96 | 5.34 s | good |
| M_grey_concrete__tee_patterned_normal | 0.9980 | 0.999 | 0.063 | 0.02% | 0.18% | 5.07 | 14.07 | 0.89 | 3.04 | 5.57 s | good |
| M_grey_concrete__tee_red_normal | 0.9992 | 1.000 | 0.047 | 0.04% | 0.04% | 3.43 | 9.31 | 0.36 | 1.33 | 5.87 s | good |
| M_grey_concrete__trousers_pink_normal | 0.9977 | 0.975 | 0.086 | 0.17% | 0.06% | 6.54 | 18.85 | 2.00 | 7.36 | 4.80 s | good |
| M_grey_concrete__trousers_white_normal | 0.9977 | 0.972 | 0.086 | 0.19% | 0.04% | 5.16 | 15.84 | 2.12 | 8.15 | 5.72 s | good |
| M_grey_towel__bag_grey_small | 0.9824 | 0.991 | 0.131 | 0.10% | 1.69% | 6.06 | 17.03 | 1.20 | 3.90 | 13.55 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_grey_towel__bag_navy_normal | 0.9964 | 1.000 | 0.054 | 0.00% | 0.36% | 4.00 | 11.65 | 0.69 | 2.62 | 8.14 s | good |
| M_grey_towel__bag_yellow_normal | 0.9994 | 1.000 | 0.039 | 0.04% | 0.02% | 3.67 | 9.48 | 0.24 | 1.33 | 7.19 s | good |
| M_grey_towel__jacket_beige_normal | 0.9975 | 0.874 | 0.064 | 0.17% | 0.08% | 4.68 | 13.96 | 1.77 | 5.84 | 5.40 s | good |
| M_grey_towel__jacket_grey_closeup | 0.9973 | 0.783 | 0.111 | 0.20% | 0.07% | 5.75 | 17.54 | 3.81 | 12.88 | 7.95 s | good |
| M_grey_towel__jacket_grey_normal | 0.9964 | 0.851 | 0.081 | 0.28% | 0.08% | 5.16 | 16.36 | 2.46 | 7.67 | 5.09 s | good |
| M_grey_towel__tee_black_closeup | 0.0083 | 0.768 | 0.763 | 98.62% | 65.38% | 41.72 | 64.72 | 2.00 | 4279.10 | 10.06 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_grey_towel__tee_black_normal | 0.9987 | 1.000 | 0.047 | 0.00% | 0.13% | 4.05 | 12.33 | 0.52 | 2.11 | 4.94 s | good |
| M_grey_towel__tee_patterned_normal | 0.9990 | 1.000 | 0.023 | 0.00% | 0.09% | 2.33 | 8.41 | 0.21 | 1.03 | 6.01 s | good |
| M_grey_towel__tee_red_normal | 0.9992 | 1.000 | 0.021 | 0.00% | 0.08% | 2.09 | 6.98 | 0.16 | 0.77 | 6.32 s | good |
| M_grey_towel__trousers_pink_normal | 0.9981 | 0.985 | 0.081 | 0.14% | 0.05% | 5.91 | 13.87 | 1.67 | 5.86 | 4.80 s | good |
| M_grey_towel__trousers_white_normal | 0.9964 | 0.948 | 0.112 | 0.33% | 0.04% | 6.16 | 15.98 | 3.22 | 11.09 | 5.72 s | good |
| M_light_wood__bag_beige_normal | 0.9992 | 1.000 | 0.041 | 0.03% | 0.05% | 2.98 | 8.01 | 0.30 | 1.85 | 7.06 s | good |
| M_light_wood__bag_grey_normal | 0.9992 | 1.000 | 0.053 | 0.05% | 0.04% | 3.25 | 9.41 | 0.44 | 2.63 | 6.95 s | good |
| M_light_wood__bag_navy_small | 0.9974 | 1.000 | 0.065 | 0.21% | 0.05% | 6.69 | 24.32 | 0.24 | 1.54 | 7.23 s | good |
| M_light_wood__jacket_navy_closeup | 0.9978 | 0.841 | 0.094 | 0.17% | 0.06% | 7.61 | 23.86 | 3.38 | 11.35 | 4.48 s | good |
| M_light_wood__jacket_pink_normal | 0.9981 | 0.880 | 0.054 | 0.04% | 0.15% | 5.42 | 19.50 | 1.47 | 5.46 | 4.36 s | good |
| M_light_wood__jacket_white_normal | 0.9980 | 0.880 | 0.055 | 0.02% | 0.19% | 3.55 | 11.35 | 1.46 | 5.47 | 4.61 s | good |
| M_light_wood__tee_navy_normal | 0.9993 | 0.999 | 0.065 | 0.02% | 0.05% | 6.72 | 20.31 | 0.70 | 2.72 | 5.23 s | good |
| M_light_wood__tee_white_closeup | 0.1323 | 0.001 | 0.500 | 78.12% | 65.40% | 24.29 | 53.70 | 9.24 | 3752.09 | 8.50 s | good |
| M_light_wood__tee_yellow_normal | 0.9997 | 1.000 | 0.017 | 0.01% | 0.02% | 1.46 | 3.49 | 0.07 | 0.26 | 4.96 s | good |
| M_light_wood__trousers_black_normal | 0.9990 | 0.996 | 0.068 | 0.07% | 0.03% | 7.88 | 22.03 | 1.22 | 4.61 | 5.57 s | good |
| M_light_wood__trousers_patterned_normal | 0.9994 | 0.995 | 0.039 | 0.05% | 0.01% | 3.25 | 10.06 | 0.50 | 1.23 | 5.62 s | good |
| M_light_wood__trousers_red_normal | 0.9989 | 0.994 | 0.040 | 0.03% | 0.08% | 4.48 | 11.51 | 0.50 | 1.72 | 4.55 s | good |
| M_marble__bag_beige_small | 0.0223 | 0.000 | 0.573 | 0.00% | 4387.66% | 19.72 | 34.75 | 6.20 | 4194.42 | 9.77 s | check: The item fills almost the whole frame |
| M_marble__bag_navy_normal | 0.9980 | 1.000 | 0.019 | 0.01% | 0.19% | 2.20 | 6.72 | 0.18 | 0.77 | 12.46 s | good |
| M_marble__bag_yellow_normal | 0.9962 | 0.998 | 0.072 | 0.13% | 0.25% | 4.48 | 11.26 | 1.13 | 4.14 | 15.66 s | good |
| M_marble__jacket_beige_closeup | 0.9983 | 0.838 | 0.087 | 0.12% | 0.06% | 5.37 | 14.62 | 2.92 | 10.58 | 8.88 s | good |
| M_marble__jacket_beige_normal | 0.9974 | 0.875 | 0.065 | 0.18% | 0.08% | 4.75 | 14.25 | 1.86 | 6.09 | 5.28 s | good |
| M_marble__jacket_grey_normal | 0.9965 | 0.867 | 0.080 | 0.27% | 0.08% | 5.19 | 16.23 | 2.49 | 7.52 | 5.00 s | good |
| M_marble__tee_black_normal | 0.9986 | 1.000 | 0.044 | 0.00% | 0.14% | 3.55 | 10.81 | 0.47 | 1.90 | 4.56 s | good |
| M_marble__tee_patterned_normal | 0.9990 | 1.000 | 0.022 | 0.00% | 0.10% | 1.99 | 7.36 | 0.26 | 1.18 | 5.79 s | good |
| M_marble__tee_red_normal | 0.9979 | 0.999 | 0.057 | 0.00% | 0.21% | 3.94 | 12.17 | 0.79 | 3.05 | 4.67 s | good |
| M_marble__trousers_pink_normal | 0.9973 | 0.987 | 0.101 | 0.15% | 0.12% | 7.03 | 18.14 | 2.32 | 7.73 | 7.01 s | good |
| M_marble__trousers_white_normal | 0.9972 | 0.983 | 0.096 | 0.24% | 0.04% | 5.40 | 13.20 | 2.35 | 8.54 | 5.80 s | good |
| M_navy_bedding__bag_navy_small | 0.7207 | 0.811 | 0.286 | 0.01% | 38.73% | 21.83 | 63.33 | 2.37 | 39.88 | 11.14 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_navy_bedding__bag_pink_normal | 0.9982 | 1.000 | 0.026 | 0.00% | 0.18% | 3.35 | 7.88 | 0.12 | 1.02 | 7.52 s | good |
| M_navy_bedding__bag_white_normal | 0.9977 | 1.000 | 0.030 | 0.01% | 0.22% | 2.97 | 7.31 | 0.19 | 1.42 | 6.40 s | good |
| M_navy_bedding__jacket_black_normal | 0.9948 | 0.824 | 0.123 | 0.31% | 0.20% | 9.04 | 27.66 | 3.69 | 11.48 | 5.65 s | good |
| M_navy_bedding__jacket_navy_closeup | 0.9970 | 0.798 | 0.126 | 0.25% | 0.05% | 10.56 | 29.27 | 4.17 | 13.62 | 5.33 s | good |
| M_navy_bedding__jacket_patterned_normal | 0.9959 | 0.880 | 0.082 | 0.33% | 0.08% | 8.47 | 33.20 | 2.59 | 7.81 | 5.27 s | good |
| M_navy_bedding__jacket_red_normal | 0.9983 | 0.882 | 0.048 | 0.06% | 0.11% | 5.60 | 22.02 | 1.34 | 4.97 | 5.41 s | good |
| M_navy_bedding__tee_beige_normal | 0.9997 | 1.000 | 0.031 | 0.03% | 0.00% | 1.76 | 3.67 | 0.15 | 0.29 | 6.51 s | good |
| M_navy_bedding__tee_grey_normal | 0.9996 | 1.000 | 0.035 | 0.03% | 0.01% | 1.89 | 4.98 | 0.23 | 0.71 | 4.70 s | good |
| M_navy_bedding__tee_white_closeup | 0.9998 | 1.000 | 0.032 | 0.02% | 0.00% | 1.53 | 3.59 | 0.13 | 2.04 | 8.84 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_navy_bedding__trousers_navy_normal | 0.9988 | 0.992 | 0.153 | 0.01% | 0.11% | 15.00 | 35.23 | 4.31 | 16.64 | 4.98 s | good |
| M_navy_bedding__trousers_yellow_normal | 0.9992 | 0.995 | 0.038 | 0.05% | 0.02% | 3.90 | 10.57 | 0.55 | 1.94 | 5.62 s | good |
| M_pink_carpet__bag_pink_normal | 0.7167 | 0.737 | 0.315 | 0.08% | 39.41% | 22.67 | 71.54 | 8.94 | 244.78 | 6.48 s | check: Item and background are similar in colour, so edges may be soft |
| M_pink_carpet__bag_white_normal | 0.9960 | 0.989 | 0.077 | 0.06% | 0.34% | 5.61 | 16.13 | 1.43 | 5.01 | 6.83 s | good |
| M_pink_carpet__jacket_black_normal | 0.9958 | 0.862 | 0.094 | 0.01% | 0.41% | 9.31 | 28.51 | 2.64 | 8.82 | 4.17 s | good |
| M_pink_carpet__jacket_patterned_normal | 0.9945 | 0.822 | 0.105 | 0.28% | 0.26% | 11.40 | 38.07 | 3.28 | 10.11 | 5.83 s | good |
| M_pink_carpet__jacket_pink_closeup | 0.9676 | 0.538 | 0.188 | 1.28% | 2.03% | 13.70 | 63.21 | 5.27 | 91.50 | 8.51 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_pink_carpet__jacket_red_normal | 0.9965 | 0.873 | 0.095 | 0.26% | 0.09% | 9.82 | 32.41 | 2.40 | 8.56 | 4.93 s | good |
| M_pink_carpet__tee_beige_normal | 0.9940 | 0.930 | 0.124 | 0.02% | 0.59% | 6.39 | 22.73 | 3.95 | 8.37 | 4.88 s | check: Item and background are similar in colour, so edges may be soft |
| M_pink_carpet__tee_grey_normal | 0.9937 | 0.903 | 0.124 | 0.01% | 0.62% | 6.98 | 25.00 | 3.97 | 8.22 | 4.53 s | good |
| M_pink_carpet__trousers_navy_normal | 0.9957 | 0.959 | 0.086 | 0.01% | 0.42% | 6.29 | 19.39 | 3.00 | 7.59 | 4.26 s | good |
| M_pink_carpet__trousers_yellow_normal | 0.9961 | 0.954 | 0.086 | 0.04% | 0.35% | 6.15 | 16.53 | 2.90 | 7.26 | 4.60 s | good |
| M_red_blanket__bag_beige_normal | 0.9987 | 0.999 | 0.046 | 0.02% | 0.10% | 3.32 | 8.70 | 0.36 | 2.09 | 6.14 s | good |
| M_red_blanket__bag_grey_normal | 0.9953 | 0.987 | 0.067 | 0.01% | 0.46% | 3.98 | 10.90 | 0.95 | 3.67 | 8.09 s | good |
| M_red_blanket__jacket_pink_normal | 0.9980 | 0.879 | 0.055 | 0.10% | 0.09% | 6.08 | 21.91 | 1.52 | 5.13 | 4.95 s | good |
| M_red_blanket__jacket_red_closeup | 0.9919 | 0.612 | 0.113 | 0.61% | 0.21% | 11.27 | 35.26 | 6.05 | 29.29 | 3.73 s | good |
| M_red_blanket__jacket_white_normal | 0.9983 | 0.881 | 0.050 | 0.03% | 0.15% | 3.34 | 11.10 | 1.38 | 5.12 | 4.32 s | good |
| M_red_blanket__tee_navy_normal | 0.9982 | 1.000 | 0.057 | 0.00% | 0.18% | 6.07 | 16.12 | 0.74 | 2.78 | 5.90 s | good |
| M_red_blanket__tee_white_closeup | 0.0021 | 0.823 | 0.829 | 99.65% | 65.40% | 55.66 | 87.36 | 1.68 | 4303.06 | 8.97 s | good |
| M_red_blanket__tee_yellow_normal | 0.9995 | 1.000 | 0.039 | 0.04% | 0.01% | 2.44 | 5.93 | 0.25 | 0.93 | 3.99 s | good |
| M_red_blanket__trousers_black_normal | 0.9976 | 0.988 | 0.064 | 0.01% | 0.23% | 5.53 | 16.78 | 1.35 | 5.01 | 5.19 s | good |
| M_red_blanket__trousers_patterned_normal | 0.9334 | 0.754 | 0.250 | 0.01% | 7.12% | 21.30 | 81.91 | 9.39 | 101.70 | 4.79 s | good |
| M_red_blanket__trousers_red_normal | 0.0244 | 0.030 | 0.493 | 97.54% | 0.60% | 40.73 | 89.83 | 19.28 | 1360.31 | 11.31 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_plaster__bag_black_normal | 0.9980 | 1.000 | 0.021 | 0.04% | 0.16% | 1.72 | 7.05 | 0.19 | 0.97 | 5.26 s | good |
| M_white_plaster__bag_patterned_normal | 0.9987 | 1.000 | 0.012 | 0.00% | 0.13% | 1.67 | 6.40 | 0.08 | 0.46 | 8.15 s | good |
| M_white_plaster__bag_red_normal | 0.9982 | 1.000 | 0.014 | 0.00% | 0.18% | 2.83 | 9.03 | 0.11 | 0.62 | 8.70 s | good |
| M_white_plaster__bag_white_small | 0.7088 | 0.792 | 0.336 | 0.22% | 40.79% | 16.90 | 49.17 | 3.60 | 41.73 | 12.21 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_plaster__jacket_navy_normal | 0.9965 | 0.881 | 0.078 | 0.08% | 0.27% | 9.18 | 30.14 | 2.01 | 7.35 | 5.33 s | good |
| M_white_plaster__jacket_yellow_normal | 0.9972 | 0.880 | 0.074 | 0.19% | 0.09% | 6.84 | 26.93 | 1.91 | 6.48 | 5.64 s | good |
| M_white_plaster__tee_pink_normal | 0.9970 | 0.999 | 0.087 | 0.00% | 0.30% | 6.22 | 21.48 | 1.62 | 5.27 | 4.21 s | good |
| M_white_plaster__tee_white_normal | 0.9892 | 0.727 | 0.220 | 0.06% | 1.03% | 11.17 | 33.92 | 8.66 | 18.34 | 5.13 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_plaster__trousers_beige_normal | 0.9956 | 0.994 | 0.093 | 0.00% | 0.44% | 5.24 | 14.84 | 3.24 | 9.40 | 5.12 s | good |
| M_white_plaster__trousers_grey_normal | 0.9978 | 0.995 | 0.053 | 0.00% | 0.22% | 3.34 | 9.86 | 1.28 | 4.90 | 5.10 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_sheet__bag_navy_normal | 0.9981 | 1.000 | 0.018 | 0.02% | 0.17% | 2.51 | 8.08 | 0.14 | 0.71 | 7.37 s | good |
| M_white_sheet__bag_white_small | 0.7112 | 0.805 | 0.306 | 0.10% | 40.47% | 16.36 | 53.11 | 3.09 | 40.74 | 7.24 s | check: Item and background are similar in colour, so edges may be soft |
| M_white_sheet__bag_yellow_normal | 0.9966 | 1.000 | 0.029 | 0.01% | 0.33% | 3.54 | 10.11 | 0.33 | 1.59 | 6.53 s | good |
| M_white_sheet__jacket_beige_normal | 0.9954 | 0.848 | 0.118 | 0.38% | 0.08% | 8.74 | 26.71 | 3.37 | 9.97 | 9.92 s | check: Some background may be left between parts of the item |
| M_white_sheet__jacket_grey_normal | 0.9947 | 0.844 | 0.133 | 0.38% | 0.16% | 9.77 | 29.61 | 3.99 | 12.39 | 4.24 s | check: Some background may be left between parts of the item |
| M_white_sheet__jacket_white_closeup | 0.0215 | 0.111 | 0.488 | 97.85% | 0.06% | 31.56 | 62.06 | 23.86 | 2515.20 | 12.44 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_sheet__tee_black_closeup | 0.0002 | 0.999 | 0.846 | 99.96% | 65.38% | 51.65 | 64.83 | 0.53 | 4312.63 | 10.82 s | check: Hard to tell the item from the surface, check the right part was kept |
| M_white_sheet__tee_black_normal | 0.9985 | 1.000 | 0.043 | 0.00% | 0.15% | 3.75 | 10.83 | 0.44 | 1.96 | 5.52 s | good |
| M_white_sheet__tee_patterned_normal | 0.9981 | 1.000 | 0.048 | 0.00% | 0.19% | 5.54 | 13.92 | 0.56 | 2.47 | 5.35 s | good |
| M_white_sheet__tee_red_normal | 0.9988 | 1.000 | 0.022 | 0.00% | 0.12% | 2.39 | 8.99 | 0.23 | 1.22 | 4.51 s | good |
| M_white_sheet__trousers_pink_normal | 0.9962 | 0.995 | 0.098 | 0.00% | 0.38% | 8.08 | 24.11 | 2.66 | 8.86 | 4.74 s | good |
| M_white_sheet__trousers_white_normal | 0.9854 | 0.749 | 0.242 | 0.09% | 1.39% | 13.27 | 41.28 | 11.84 | 29.62 | 7.46 s | check: Item and background are similar in colour, so edges may be soft |
| X_000__tee_normal | 0.9922 | 0.934 | 0.179 | 0.03% | 0.76% | 5.69 | 17.11 | 6.12 | 15.55 | 4.02 s | check: Item and background are similar in colour, so edges may be soft |
| X_001__tee_normal | 0.9944 | 0.970 | 0.172 | 0.06% | 0.50% | 8.70 | 23.00 | 4.80 | 13.58 | 3.22 s | good |
| X_003__trousers_normal | 0.9988 | 0.994 | 0.041 | 0.08% | 0.04% | 5.36 | 13.88 | 0.63 | 2.25 | 3.99 s | good |
| X_004__tee_normal | 0.9992 | 0.999 | 0.108 | 0.04% | 0.04% | 8.99 | 21.84 | 1.84 | 7.44 | 3.82 s | good |
| X_005__tee_small | 0.9021 | 0.720 | 0.196 | 0.05% | 10.79% | 9.64 | 43.73 | 2.70 | 20.56 | 8.25 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_006__bag_small | 0.9799 | 0.965 | 0.134 | 0.64% | 1.40% | 7.47 | 25.63 | 1.14 | 3.66 | 8.45 s | good |
| X_007__bag_normal | 0.9965 | 1.000 | 0.124 | 0.02% | 0.33% | 9.46 | 26.32 | 2.14 | 9.04 | 9.19 s | good |
| X_008__jacket_normal | 0.9963 | 0.875 | 0.087 | 0.31% | 0.06% | 4.81 | 15.83 | 2.63 | 7.90 | 6.02 s | good |
| X_009__tee_closeup | 0.0107 | 0.707 | 0.743 | 98.23% | 65.40% | 40.22 | 63.65 | 2.46 | 4271.30 | 12.06 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_010__trousers_small | 0.9796 | 0.900 | 0.217 | 0.69% | 1.37% | 11.34 | 26.54 | 3.66 | 10.16 | 7.34 s | check: Item and background are similar in colour, so edges may be soft |
| X_011__jacket_normal | 0.9959 | 0.873 | 0.086 | 0.31% | 0.09% | 5.45 | 19.58 | 2.81 | 8.48 | 4.73 s | good |
| X_012__bag_normal | 0.9969 | 1.000 | 0.087 | 0.12% | 0.19% | 5.26 | 13.48 | 1.28 | 5.65 | 5.65 s | good |
| X_013__bag_normal | 0.9904 | 0.940 | 0.206 | 0.11% | 0.87% | 7.94 | 17.02 | 6.13 | 20.47 | 6.73 s | check: Item and background are similar in colour, so edges may be soft |
| X_014__jacket_closeup | 0.9920 | 0.730 | 0.138 | 0.18% | 0.63% | 7.91 | 25.01 | 3.77 | 25.81 | 7.85 s | good |
| X_015__trousers_closeup | 0.0002 | 0.765 | 0.675 | 99.98% | 8.89% | 17.24 | 38.86 | 6.70 | 2801.26 | 13.36 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_016__jacket_normal | 0.9959 | 0.898 | 0.086 | 0.34% | 0.07% | 11.22 | 46.20 | 2.84 | 8.42 | 5.66 s | good |
| X_017__tee_normal | 0.9956 | 0.995 | 0.110 | 0.00% | 0.44% | 4.58 | 11.95 | 2.67 | 8.05 | 5.39 s | good |
| X_018__trousers_normal | 0.9923 | 0.953 | 0.180 | 0.11% | 0.67% | 10.23 | 28.50 | 7.73 | 20.14 | 4.97 s | check: Item and background are similar in colour, so edges may be soft |
| X_019__bag_normal | 0.7196 | 0.799 | 0.298 | 0.19% | 38.70% | 19.64 | 61.17 | 8.52 | 244.77 | 7.55 s | check: Item and background are similar in colour, so edges may be soft |
| X_020__jacket_closeup | 0.9959 | 0.742 | 0.151 | 0.23% | 0.18% | 7.10 | 19.10 | 4.84 | 16.46 | 5.97 s | good |
| X_021__trousers_normal | 0.9817 | 0.865 | 0.212 | 0.01% | 1.85% | 15.08 | 54.49 | 8.76 | 36.83 | 5.05 s | good |
| X_022__jacket_normal | 0.9942 | 0.837 | 0.115 | 0.33% | 0.25% | 6.21 | 17.25 | 3.85 | 11.14 | 5.65 s | good |
| X_024__jacket_normal | 0.9955 | 0.862 | 0.099 | 0.40% | 0.06% | 4.73 | 13.51 | 3.10 | 9.18 | 4.70 s | check: Some background may be left between parts of the item |
| X_025__bag_normal | 0.9863 | 0.861 | 0.134 | 0.01% | 1.38% | 9.63 | 30.51 | 3.45 | 12.20 | 9.72 s | check: Item and background are similar in colour, so edges may be soft |
| X_026__jacket_closeup | 0.9969 | 0.802 | 0.116 | 0.17% | 0.14% | 9.14 | 22.98 | 3.58 | 13.45 | 5.12 s | good |
| X_028__bag_closeup | 0.9994 | 1.000 | 0.043 | 0.04% | 0.03% | 3.62 | 9.80 | 0.45 | 2.95 | 4.00 s | good |
| X_029__trousers_normal | 0.9920 | 0.941 | 0.158 | 0.06% | 0.74% | 2.70 | 6.92 | 7.17 | 18.84 | 5.79 s | check: Item and background are similar in colour, so edges may be soft |
| X_030__trousers_normal | 0.9882 | 0.869 | 0.201 | 0.04% | 1.15% | 12.70 | 37.38 | 7.01 | 27.87 | 5.00 s | check: Item and background are similar in colour, so edges may be soft |
| X_031__trousers_normal | 0.9911 | 0.940 | 0.184 | 0.01% | 0.89% | 9.64 | 22.51 | 9.20 | 24.42 | 4.01 s | check: Item and background are similar in colour, so edges may be soft |
| X_032__jacket_closeup | 0.9969 | 0.754 | 0.113 | 0.22% | 0.09% | 10.17 | 34.07 | 3.71 | 12.97 | 6.79 s | good |
| X_033__trousers_normal | 0.9966 | 0.993 | 0.080 | 0.03% | 0.31% | 3.44 | 11.24 | 2.55 | 7.10 | 4.80 s | check: Item and background are similar in colour, so edges may be soft |
| X_034__trousers_normal | 0.9922 | 0.943 | 0.185 | 0.08% | 0.71% | 7.71 | 20.88 | 8.25 | 20.39 | 5.79 s | check: Item and background are similar in colour, so edges may be soft |
| X_035__jacket_normal | 0.9941 | 0.833 | 0.130 | 0.40% | 0.19% | 7.07 | 21.00 | 4.05 | 13.06 | 5.07 s | good |
| X_036__jacket_closeup | 0.0500 | 0.434 | 0.708 | 91.74% | 65.39% | 49.28 | 103.46 | 7.49 | 3976.93 | 6.89 s | good |
| X_037__bag_small | 0.7126 | 0.801 | 0.290 | 0.15% | 40.11% | 13.74 | 44.11 | 2.70 | 40.28 | 7.41 s | check: Item and background are similar in colour, so edges may be soft |
| X_038__bag_small | 0.7127 | 0.799 | 0.294 | 0.11% | 40.15% | 15.21 | 50.90 | 2.85 | 40.36 | 14.51 s | check: Item and background are similar in colour, so edges may be soft |
| X_039__trousers_small | 0.9271 | 0.768 | 0.264 | 0.13% | 7.73% | 12.58 | 41.64 | 4.71 | 20.96 | 11.10 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_040__tee_small | 0.9948 | 0.999 | 0.055 | 0.08% | 0.44% | 5.16 | 14.10 | 0.33 | 1.14 | 8.12 s | good |
| X_041__tee_normal | 0.9986 | 1.000 | 0.040 | 0.00% | 0.14% | 3.36 | 10.10 | 0.37 | 1.68 | 7.52 s | good |
| X_042__tee_normal | 0.9986 | 1.000 | 0.030 | 0.02% | 0.12% | 3.22 | 13.26 | 0.40 | 1.66 | 5.20 s | check: Item and background are similar in colour, so edges may be soft |
| X_043__jacket_closeup | 0.9934 | 0.777 | 0.112 | 0.11% | 0.55% | 5.81 | 17.75 | 3.37 | 22.40 | 7.59 s | good |
| X_044__trousers_normal | 0.9971 | 0.996 | 0.082 | 0.00% | 0.29% | 5.18 | 11.84 | 2.01 | 7.05 | 5.08 s | good |
| X_046__tee_closeup | 0.0960 | 0.001 | 0.500 | 84.12% | 65.40% | 19.46 | 44.99 | 8.06 | 3907.33 | 8.63 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_047__tee_small | 0.9983 | 1.000 | 0.040 | 0.05% | 0.11% | 1.67 | 5.06 | 0.11 | 0.42 | 7.57 s | good |
| X_048__tee_normal | 0.9981 | 0.997 | 0.161 | 0.06% | 0.13% | 6.49 | 14.87 | 3.63 | 13.18 | 6.15 s | good |
| X_049__tee_closeup | 0.1114 | 0.001 | 0.500 | 81.57% | 65.40% | 19.88 | 44.33 | 8.51 | 3844.31 | 11.82 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_050__jacket_normal | 0.9949 | 0.847 | 0.122 | 0.43% | 0.09% | 7.65 | 24.31 | 3.62 | 11.83 | 5.59 s | good |
| X_051__tee_closeup | 0.1489 | 0.000 | 0.499 | 75.37% | 65.38% | 22.70 | 46.10 | 8.01 | 3676.51 | 10.93 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_052__bag_normal | 0.9946 | 0.996 | 0.146 | 0.07% | 0.48% | 9.08 | 23.19 | 3.89 | 15.01 | 8.85 s | check: Item and background are similar in colour, so edges may be soft |
| X_053__jacket_small | 0.9982 | 0.992 | 0.031 | 0.10% | 0.08% | 3.04 | 12.15 | 0.14 | 0.84 | 9.24 s | good |
| X_054__jacket_normal | 0.9967 | 0.873 | 0.072 | 0.25% | 0.08% | 5.84 | 21.59 | 2.19 | 7.08 | 5.25 s | good |
| X_055__tee_normal | 0.9919 | 0.872 | 0.191 | 0.03% | 0.78% | 7.96 | 21.85 | 6.27 | 15.86 | 5.50 s | check: Item and background are similar in colour, so edges may be soft |
| X_056__trousers_normal | 0.9866 | 0.894 | 0.198 | 0.10% | 1.25% | 7.97 | 25.33 | 9.19 | 27.53 | 7.04 s | check: Item and background are similar in colour, so edges may be soft |
| X_057__tee_closeup | 0.4120 | 0.002 | 0.499 | 31.86% | 65.40% | 25.08 | 47.65 | 7.23 | 2588.75 | 9.82 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_058__trousers_closeup | 0.6833 | 0.362 | 0.297 | 0.08% | 46.22% | 21.39 | 55.63 | 9.34 | 1191.75 | 9.70 s | good |
| X_059__bag_closeup | 0.9870 | 0.759 | 0.250 | 0.91% | 0.39% | 10.61 | 36.70 | 7.64 | 41.43 | 5.83 s | check: Item and background are similar in colour, so edges may be soft |
| X_060__trousers_normal | 0.9601 | 0.844 | 0.149 | 0.00% | 4.16% | 6.83 | 40.29 | 5.12 | 58.17 | 4.68 s | check: Item and background are similar in colour, so edges may be soft |
| X_061__tee_normal | 0.9958 | 0.904 | 0.215 | 0.06% | 0.37% | 17.32 | 38.34 | 6.13 | 19.13 | 5.64 s | check: Item and background are similar in colour, so edges may be soft |
| X_062__jacket_normal | 0.9964 | 0.872 | 0.074 | 0.28% | 0.08% | 5.62 | 17.77 | 2.22 | 7.46 | 4.04 s | good |
| X_063__bag_closeup | 0.9978 | 0.992 | 0.089 | 0.01% | 0.22% | 7.48 | 20.35 | 1.71 | 7.07 | 4.21 s | good |
| X_064__bag_normal | 0.9950 | 0.982 | 0.084 | 0.03% | 0.47% | 5.35 | 15.31 | 1.76 | 7.24 | 8.09 s | check: Item and background are similar in colour, so edges may be soft |
| X_065__bag_normal | 0.9896 | 0.936 | 0.088 | 0.00% | 1.05% | 5.47 | 14.83 | 3.18 | 7.23 | 10.81 s | good |
| X_066__trousers_small | 0.9853 | 0.919 | 0.178 | 0.75% | 0.72% | 10.17 | 24.73 | 2.74 | 7.93 | 6.64 s | check: Item and background are similar in colour, so edges may be soft |
| X_067__bag_normal | 0.9980 | 1.000 | 0.035 | 0.09% | 0.11% | 4.79 | 15.22 | 0.36 | 1.84 | 7.08 s | good |
| X_068__trousers_normal | 0.9977 | 0.985 | 0.065 | 0.01% | 0.22% | 4.02 | 10.48 | 1.45 | 4.32 | 4.15 s | good |
| X_069__jacket_small | 0.9942 | 0.982 | 0.074 | 0.54% | 0.04% | 3.80 | 14.07 | 0.57 | 1.99 | 7.71 s | good |
| X_070__tee_small | 0.9977 | 1.000 | 0.037 | 0.01% | 0.22% | 2.95 | 10.07 | 0.11 | 0.49 | 7.23 s | good |
| X_071__jacket_normal | 0.9985 | 0.881 | 0.047 | 0.07% | 0.08% | 3.17 | 10.10 | 1.30 | 4.40 | 4.38 s | good |
| X_072__bag_closeup | 0.9996 | 1.000 | 0.030 | 0.00% | 0.04% | 4.42 | 17.37 | 0.24 | 1.14 | 4.98 s | good |
| X_073__trousers_normal | 0.9943 | 0.955 | 0.149 | 0.03% | 0.54% | 4.65 | 12.84 | 5.26 | 17.08 | 5.36 s | check: Item and background are similar in colour, so edges may be soft |
| X_074__bag_normal | 0.9903 | 0.963 | 0.119 | 0.01% | 0.96% | 5.23 | 14.26 | 3.41 | 10.68 | 8.06 s | check: Item and background are similar in colour, so edges may be soft |
| X_075__jacket_normal | 0.9967 | 0.864 | 0.077 | 0.24% | 0.09% | 6.90 | 23.56 | 2.22 | 7.20 | 5.81 s | good |
| X_076__bag_normal | 0.9975 | 1.000 | 0.038 | 0.03% | 0.23% | 2.22 | 5.57 | 0.43 | 1.58 | 6.92 s | good |
| X_077__bag_small | 0.9959 | 1.000 | 0.032 | 0.09% | 0.33% | 2.54 | 8.97 | 0.12 | 0.52 | 7.39 s | good |
| X_078__tee_normal | 0.9975 | 0.989 | 0.222 | 0.09% | 0.16% | 15.97 | 35.31 | 6.17 | 20.14 | 4.80 s | check: Item and background are similar in colour, so edges may be soft |
| X_079__jacket_closeup | 0.9885 | 0.421 | 0.124 | 1.10% | 0.05% | 6.43 | 18.59 | 11.40 | 42.32 | 6.51 s | check: Some background may be left between parts of the item |
| X_080__tee_closeup | 0.0664 | 0.512 | 0.603 | 89.02% | 65.40% | 38.79 | 69.79 | 4.64 | 4026.97 | 9.92 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_081__bag_normal | 0.9026 | 0.767 | 0.082 | 0.02% | 10.77% | 3.70 | 10.80 | 8.38 | 67.29 | 5.46 s | check: Item and background are similar in colour, so edges may be soft |
| X_082__bag_small | 0.9964 | 1.000 | 0.069 | 0.30% | 0.06% | 4.12 | 11.79 | 0.27 | 1.34 | 9.46 s | good |
| X_083__bag_closeup | 0.9995 | 1.000 | 0.038 | 0.03% | 0.02% | 3.67 | 10.11 | 0.27 | 1.78 | 5.99 s | good |
| X_084__trousers_normal | 0.9990 | 0.996 | 0.062 | 0.09% | 0.01% | 5.73 | 18.26 | 0.95 | 3.27 | 4.34 s | check: Item and background are similar in colour, so edges may be soft |
| X_085__tee_small | 0.9943 | 0.997 | 0.070 | 0.40% | 0.17% | 3.90 | 13.43 | 0.50 | 1.77 | 9.33 s | good |
| X_086__jacket_normal | 0.9962 | 0.890 | 0.080 | 0.32% | 0.06% | 5.41 | 18.93 | 2.54 | 7.97 | 5.36 s | good |
| X_087__trousers_normal | 0.9930 | 0.887 | 0.201 | 0.02% | 0.69% | 9.95 | 20.81 | 7.09 | 24.77 | 3.93 s | check: Item and background are similar in colour, so edges may be soft |
| X_088__tee_normal | 0.9936 | 0.925 | 0.164 | 0.22% | 0.42% | 11.64 | 36.47 | 4.42 | 13.22 | 5.06 s | good |
| X_090__tee_normal | 0.9993 | 1.000 | 0.040 | 0.06% | 0.01% | 2.92 | 7.19 | 0.19 | 0.79 | 3.84 s | good |
| X_091__tee_normal | 0.9997 | 1.000 | 0.023 | 0.01% | 0.03% | 1.10 | 2.36 | 0.09 | 0.08 | 5.77 s | good |
| X_092__trousers_normal | 0.9965 | 0.969 | 0.104 | 0.20% | 0.15% | 5.55 | 19.77 | 3.39 | 11.59 | 5.28 s | check: Item and background are similar in colour, so edges may be soft |
| X_093__bag_normal | 0.9896 | 0.939 | 0.129 | 0.04% | 1.02% | 7.67 | 22.95 | 3.94 | 12.12 | 7.82 s | check: Item and background are similar in colour, so edges may be soft |
| X_094__bag_small | 0.9953 | 1.000 | 0.062 | 0.36% | 0.11% | 3.32 | 7.57 | 0.23 | 1.31 | 6.70 s | good |
| X_095__bag_normal | 0.7184 | 0.808 | 0.271 | 0.09% | 39.08% | 12.01 | 42.09 | 7.36 | 240.90 | 5.34 s | check: Item and background are similar in colour, so edges may be soft |
| X_096__jacket_small | 0.9963 | 0.980 | 0.057 | 0.36% | 0.01% | 3.68 | 10.28 | 0.37 | 1.43 | 7.85 s | good |
| X_097__trousers_normal | 0.9972 | 0.985 | 0.119 | 0.06% | 0.22% | 10.48 | 26.20 | 3.64 | 12.70 | 6.04 s | check: Item and background are similar in colour, so edges may be soft |
| X_098__trousers_closeup | 0.9010 | 0.463 | 0.369 | 0.02% | 10.97% | 16.32 | 37.82 | 10.45 | 292.10 | 10.12 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_099__tee_normal | 0.9899 | 0.860 | 0.177 | 0.01% | 1.01% | 8.00 | 24.25 | 6.28 | 15.38 | 6.59 s | check: Item and background are similar in colour, so edges may be soft |
| X_100__bag_closeup | 0.9994 | 0.998 | 0.052 | 0.02% | 0.05% | 3.96 | 10.76 | 0.74 | 3.67 | 5.12 s | good |
| X_101__trousers_closeup | 0.9172 | 0.542 | 0.329 | 0.02% | 9.01% | 18.40 | 49.19 | 8.36 | 235.91 | 10.32 s | check: Some background may be left between parts of the item |
| X_102__bag_normal | 0.9975 | 0.995 | 0.054 | 0.05% | 0.20% | 2.84 | 8.29 | 0.80 | 3.35 | 6.40 s | good |
| X_103__trousers_normal | 0.9936 | 0.963 | 0.129 | 0.03% | 0.61% | 4.94 | 15.39 | 5.49 | 15.59 | 4.72 s | check: Item and background are similar in colour, so edges may be soft |
| X_104__trousers_normal | 0.9969 | 0.982 | 0.164 | 0.07% | 0.24% | 15.49 | 36.57 | 5.29 | 18.44 | 4.73 s | check: Item and background are similar in colour, so edges may be soft |
| X_105__bag_normal | 0.9955 | 1.000 | 0.073 | 0.00% | 0.46% | 5.12 | 13.50 | 1.12 | 4.78 | 6.77 s | good |
| X_106__bag_normal | 0.9974 | 1.000 | 0.042 | 0.00% | 0.26% | 4.76 | 16.50 | 0.37 | 1.62 | 7.58 s | good |
| X_107__trousers_normal | 0.9971 | 0.973 | 0.074 | 0.01% | 0.29% | 4.14 | 11.51 | 2.04 | 6.67 | 4.75 s | good |
| X_108__tee_normal | 0.9946 | 0.915 | 0.170 | 0.03% | 0.51% | 9.22 | 23.30 | 5.06 | 14.11 | 6.18 s | check: Item and background are similar in colour, so edges may be soft |
| X_109__trousers_normal | 0.9984 | 0.989 | 0.070 | 0.13% | 0.02% | 7.63 | 21.05 | 1.25 | 5.02 | 3.55 s | good |
| X_110__bag_normal | 0.7182 | 0.785 | 0.304 | 0.16% | 39.01% | 19.19 | 57.24 | 8.88 | 245.36 | 11.84 s | check: Item and background are similar in colour, so edges may be soft |
| X_111__tee_closeup | 0.1833 | 0.000 | 0.499 | 69.69% | 65.34% | 29.96 | 55.91 | 7.88 | 3533.08 | 9.99 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_112__tee_closeup | 0.0367 | 0.136 | 0.545 | 93.93% | 65.40% | 24.89 | 60.01 | 6.99 | 4163.61 | 10.07 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_113__tee_normal | 0.9980 | 0.998 | 0.086 | 0.19% | 0.01% | 4.39 | 11.92 | 1.30 | 4.92 | 5.72 s | good |
| X_114__tee_normal | 0.9974 | 0.989 | 0.201 | 0.04% | 0.21% | 19.05 | 43.38 | 5.51 | 18.77 | 4.20 s | check: Item and background are similar in colour, so edges may be soft |
| X_115__bag_small | 0.9858 | 0.997 | 0.097 | 0.07% | 1.37% | 4.91 | 15.19 | 0.82 | 2.76 | 6.52 s | check: Item and background are similar in colour, so edges may be soft |
| X_116__jacket_small | 0.9985 | 0.993 | 0.027 | 0.11% | 0.04% | 4.87 | 20.37 | 0.13 | 0.78 | 8.33 s | good |
| X_117__jacket_small | 0.9979 | 0.989 | 0.039 | 0.20% | 0.01% | 2.91 | 9.50 | 0.20 | 0.93 | 7.55 s | good |
| X_118__bag_normal | 0.9931 | 0.992 | 0.100 | 0.01% | 0.68% | 4.10 | 10.11 | 2.20 | 7.53 | 7.38 s | check: Item and background are similar in colour, so edges may be soft |
| X_120__bag_normal | 0.9985 | 1.000 | 0.071 | 0.11% | 0.05% | 4.35 | 10.84 | 0.71 | 5.00 | 8.74 s | good |
| X_121__trousers_normal | 0.9988 | 0.995 | 0.049 | 0.01% | 0.12% | 2.91 | 7.66 | 0.62 | 2.07 | 5.58 s | good |
| X_122__tee_closeup | 0.0345 | 0.014 | 0.507 | 94.29% | 65.40% | 28.87 | 66.93 | 8.24 | 4170.95 | 11.55 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_123__jacket_normal | 0.9955 | 0.883 | 0.091 | 0.37% | 0.08% | 7.70 | 24.85 | 2.84 | 8.70 | 6.11 s | good |
| X_124__bag_normal | 0.9936 | 0.987 | 0.198 | 0.12% | 0.52% | 11.56 | 25.81 | 5.34 | 19.83 | 10.46 s | check: Item and background are similar in colour, so edges may be soft |
| X_125__trousers_normal | 0.9982 | 0.994 | 0.137 | 0.03% | 0.15% | 9.64 | 23.42 | 3.88 | 14.45 | 5.54 s | good |
| X_127__tee_normal | 0.9975 | 0.995 | 0.069 | 0.00% | 0.25% | 4.67 | 16.98 | 1.17 | 3.71 | 5.15 s | good |
| X_128__bag_normal | 0.9953 | 0.999 | 0.067 | 0.01% | 0.46% | 3.56 | 11.37 | 1.30 | 5.59 | 8.33 s | check: Item and background are similar in colour, so edges may be soft |
| X_129__jacket_normal | 0.9971 | 0.910 | 0.075 | 0.01% | 0.29% | 7.35 | 25.22 | 2.01 | 7.36 | 5.83 s | good |
| X_130__tee_normal | 0.9947 | 0.984 | 0.128 | 0.00% | 0.53% | 4.32 | 12.83 | 3.64 | 10.12 | 5.58 s | check: Item and background are similar in colour, so edges may be soft |
| X_131__jacket_normal | 0.9969 | 0.909 | 0.056 | 0.24% | 0.07% | 4.15 | 16.02 | 1.69 | 6.10 | 6.54 s | good |
| X_132__trousers_normal | 0.9844 | 0.931 | 0.146 | 0.06% | 1.52% | 10.79 | 25.59 | 4.31 | 31.61 | 4.88 s | check: Item and background are similar in colour, so edges may be soft |
| X_134__jacket_normal | 0.9958 | 0.867 | 0.098 | 0.29% | 0.13% | 6.50 | 20.90 | 3.11 | 9.68 | 4.99 s | good |
| X_135__trousers_small | 0.9984 | 1.000 | 0.032 | 0.02% | 0.14% | 7.91 | 26.99 | 0.13 | 0.44 | 9.09 s | good |
| X_136__jacket_normal | 0.9966 | 0.861 | 0.083 | 0.26% | 0.08% | 4.67 | 13.47 | 2.47 | 7.44 | 6.27 s | good |
| X_137__jacket_closeup | 0.9935 | 0.794 | 0.104 | 0.12% | 0.53% | 6.17 | 19.79 | 3.05 | 22.08 | 5.60 s | check: Item and background are similar in colour, so edges may be soft |
| X_138__jacket_normal | 0.9966 | 0.909 | 0.069 | 0.27% | 0.07% | 6.19 | 22.83 | 2.16 | 7.08 | 4.24 s | good |
| X_139__trousers_closeup | 0.7020 | 0.143 | 0.446 | 0.00% | 42.45% | 20.08 | 46.21 | 14.22 | 1096.93 | 7.56 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_140__bag_normal | 0.9988 | 0.999 | 0.062 | 0.11% | 0.00% | 3.59 | 8.42 | 0.61 | 4.17 | 7.41 s | good |
| X_141__trousers_normal | 0.9931 | 0.939 | 0.160 | 0.01% | 0.68% | 7.56 | 19.61 | 6.43 | 17.71 | 4.75 s | check: Item and background are similar in colour, so edges may be soft |
| X_142__jacket_normal | 0.9980 | 0.881 | 0.057 | 0.12% | 0.08% | 4.06 | 12.49 | 1.50 | 5.09 | 4.08 s | good |
| X_143__bag_normal | 0.9975 | 0.999 | 0.047 | 0.04% | 0.21% | 3.90 | 11.47 | 0.54 | 2.05 | 6.88 s | good |
| X_144__tee_closeup | 0.1534 | 0.040 | 0.511 | 74.63% | 65.38% | 25.15 | 53.31 | 8.31 | 3659.90 | 10.64 s | check: Hard to tell the item from the surface, check the right part was kept |
| X_145__jacket_closeup | 0.9957 | 0.691 | 0.127 | 0.37% | 0.05% | 6.59 | 18.65 | 5.11 | 17.92 | 6.11 s | good |
| X_146__bag_normal | 0.9856 | 0.887 | 0.199 | 0.25% | 1.21% | 8.87 | 23.89 | 6.09 | 20.22 | 10.90 s | check: Item and background are similar in colour, so edges may be soft |
| X_147__bag_closeup | 0.9741 | 0.719 | 0.207 | 2.43% | 0.17% | 8.88 | 37.05 | 6.36 | 74.43 | 5.68 s | check: Item and background are similar in colour, so edges may be soft |
| X_148__trousers_normal | 0.9987 | 0.992 | 0.172 | 0.06% | 0.07% | 15.07 | 34.13 | 5.36 | 20.43 | 7.73 s | check: Item and background are similar in colour, so edges may be soft |
| X_149__trousers_normal | 0.9986 | 0.994 | 0.109 | 0.01% | 0.14% | 6.17 | 13.61 | 2.41 | 9.06 | 5.36 s | good |
| X_150__bag_normal | 0.7196 | 0.797 | 0.315 | 0.16% | 38.74% | 20.50 | 57.79 | 8.88 | 245.77 | 8.67 s | check: Item and background are similar in colour, so edges may be soft |
| X_151__tee_small | 0.9942 | 1.000 | 0.083 | 0.22% | 0.36% | 4.40 | 13.51 | 0.49 | 1.92 | 6.65 s | good |
| X_152__trousers_normal | 0.9924 | 0.904 | 0.175 | 0.15% | 0.62% | 5.01 | 14.22 | 7.57 | 22.04 | 4.52 s | check: Item and background are similar in colour, so edges may be soft |
| X_153__jacket_normal | 0.9969 | 0.873 | 0.073 | 0.23% | 0.08% | 6.11 | 22.08 | 2.21 | 6.88 | 4.85 s | good |
| X_154__trousers_normal | 0.9953 | 0.993 | 0.136 | 0.01% | 0.46% | 6.31 | 15.39 | 4.90 | 17.15 | 5.77 s | check: Item and background are similar in colour, so edges may be soft |
| X_155__jacket_small | 0.9965 | 0.988 | 0.049 | 0.33% | 0.02% | 3.80 | 14.87 | 0.36 | 1.54 | 6.94 s | good |
| X_156__trousers_closeup | 0.7308 | 0.572 | 0.413 | 20.68% | 8.54% | 21.99 | 48.41 | 8.78 | 756.89 | 8.14 s | good |
| X_157__trousers_normal | 0.9906 | 0.826 | 0.179 | 0.22% | 0.72% | 9.35 | 30.72 | 8.12 | 19.17 | 4.18 s | good |
| X_158__bag_normal | 0.9966 | 0.999 | 0.084 | 0.06% | 0.28% | 2.89 | 7.82 | 1.38 | 5.66 | 12.87 s | check: Item and background are similar in colour, so edges may be soft |
| X_159__jacket_small | 0.9964 | 0.981 | 0.059 | 0.35% | 0.01% | 4.05 | 12.11 | 0.36 | 1.40 | 9.41 s | good |

## Methods compared (mean over scenes)

| Method | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% |
|---|---|---|---|---|---|---|---|
| new | 0.9196 | 0.873 | 0.137 | 5.60% | 19.67% | 8.49 | 23.38 |

**No cutout produced** (Apple's model found no subject; the app keeps these as originals and flags them): M_beige_carpet__bag_beige_small, M_beige_carpet__jacket_beige_closeup, M_beige_carpet__tee_black_closeup, M_denim__bag_grey_small, M_denim__tee_white_closeup, M_floral_pattern__bag_navy_small, M_gingham__bag_grey_small, M_grey_concrete__tee_white_closeup, M_marble__tee_black_closeup, M_pink_carpet__bag_pink_small, M_pink_carpet__tee_black_closeup, M_red_blanket__bag_red_small, M_white_plaster__jacket_white_closeup, M_white_plaster__tee_black_closeup, X_002__trousers_closeup, X_023__bag_small, X_027__trousers_closeup, X_045__trousers_closeup, X_089__tee_closeup, X_119__trousers_small, X_126__tee_normal, X_133__tee_closeup. Not included in the means above.

## Why no cutout

| Scene | Reason |
|---|---|
| M_beige_carpet__bag_beige_small | Nothing to remove, the item fills the photo |
| M_beige_carpet__jacket_beige_closeup | Nothing to remove, the item fills the photo |
| M_beige_carpet__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_denim__bag_grey_small | Nothing to remove, the item fills the photo |
| M_denim__tee_white_closeup | Nothing to remove, the item fills the photo |
| M_floral_pattern__bag_navy_small | Nothing to remove, the item fills the photo |
| M_gingham__bag_grey_small | Nothing to remove, the item fills the photo |
| M_grey_concrete__tee_white_closeup | Nothing to remove, the item fills the photo |
| M_marble__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_pink_carpet__bag_pink_small | Nothing to remove, the item fills the photo |
| M_pink_carpet__tee_black_closeup | Nothing to remove, the item fills the photo |
| M_red_blanket__bag_red_small | no item found |
| M_white_plaster__jacket_white_closeup | Nothing to remove, the item fills the photo |
| M_white_plaster__tee_black_closeup | Nothing to remove, the item fills the photo |
| X_002__trousers_closeup | Nothing to remove, the item fills the photo |
| X_023__bag_small | Nothing to remove, the item fills the photo |
| X_027__trousers_closeup | Nothing to remove, the item fills the photo |
| X_045__trousers_closeup | Nothing to remove, the item fills the photo |
| X_089__tee_closeup | Nothing to remove, the item fills the photo |
| X_119__trousers_small | Nothing to remove, the item fills the photo |
| X_126__tee_normal | Nothing to remove, the item fills the photo |
| X_133__tee_closeup | Nothing to remove, the item fills the photo |

Peak memory of the whole benchmark process: 10773 MB.

No baseline yet; baseline_candidate.json can be committed as QA/baseline.json.
