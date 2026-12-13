# Production-stages

Using R, I simulated a production function and plotted its total, average and marginal product curves to show the three stages of production and how factor elasticity changes with the input level.
![Production stages plot](production_stages.png)
## Repository contents

| File | Description |
|------|-------------|
| `Production_stages.R` | Calculates TPP, APP, MPP and elasticity, finds the stage boundaries, and produces the plots |

## Requirements

- R (any recent version)
- No extra packages: the script uses base R only.

## Data

No external data is used. The script generates 200 input levels, `x`, from 0.05 to 10 in steps of 0.05, and calculates:

| Measure | Formula |
|---------|---------|
| Total physical product (TPP) | 5x + x² − 0.1x³ |
| Average physical product (APP) | TPP / x |
| Marginal physical product (MPP) | 5 + 2x − 0.3x² |
| Factor elasticity | MPP / APP |

## What the script does

1. **Generates the input levels** and calculates TPP, APP, MPP and elasticity.
2. **Finds the stage boundaries**:
   - **Stage I**: from zero to the input level where APP is at its maximum (where MPP = APP).
   - **Stage II**: from that point to where MPP reaches zero.
   - **Stage III**: beyond the point where MPP is zero, where TPP starts to fall.
3. **Plots TPP** against the input level, with dashed vertical lines marking the stage boundaries (red for maximum APP, blue for MPP = 0) and labels for Stages I, II and III.
4. **Plots MPP and APP** against the input level, with a dashed vertical line at the maximum of APP and a grey line at zero. MPP crosses APP at its maximum.
5. **Plots factor elasticity** (MPP / APP) against the input level.

The TPP plot (with stage labels) and the MPP/APP plot are drawn side by side using `par(mfrow = c(1, 2))`.

## How to run

1. Download `Production_stages.R`.
2. Open it in R or RStudio.
3. Run it from top to bottom (or section by section).


## Author

DxnAmani
