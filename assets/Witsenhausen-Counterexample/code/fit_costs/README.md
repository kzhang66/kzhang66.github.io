# From fitted signals to control laws

At each of the five effort weights and source standard deviation 5, both initializations use the same local equations and the same number of pieces on the positive half-line. The solver starts from scalar inputs. The Chebyshev coefficients are in inputs/fits. In inputs/affine, the files named by parameter contain the selected signals. The files 1.json through 5.json give the other initialization for each k = j/10. The log prefix 'submitted' denotes the selected signals. The code evaluates each signal with its own conditional mean.

## Reproducing the bounds

Run these commands from this directory. Use Python 3.10 or later with assertions enabled. The optional regeneration step also uses NumPy and SciPy.

    python3 -B replay.py
    python3 -B replay.py --regenerate
    python3 -B replay.py --only fit-2-1
    python3 -B replay.py --full --jobs 4

The first command checks digests, verifies that the ten initial cost enclosures agree with the archived endpoints, and reproduces the arithmetic in bounds.csv. The second regenerates ten fits and ten tables and checks the unrounded and reallocated splines. The last two commands rerun one or all 52 cost calculations. Log files give the enclosures used in the manuscript. Bounds on approximation errors use the cost differences of the specific designs. The comparison with all admissible pairs at the classical parameters also requires the localization proof.
