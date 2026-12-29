# Wheeler-DeWitt scattering of the Bianchi I Universe off a transient energy density

Scripts producing the figures of

> S. Lo Franco and G. Montani, *Wheeler-DeWitt scattering of the Bianchi I Universe off a transient energy density*, arXiv:2612.44941

## Contents

| File | Output |
|---|---|
| `fig1.ipynb` | Figure 1: transient density profile and its perfect fluid approximations |
| `fig2.ipynb` | Figure 2: plot of the reconstructed scalar field potential, from the tables in `data/` |
| `fig3.ipynb` | Figure 3: bounce and collapse probabilities of the independent modes, and their Dirac delta limit |
| `fig4.ipynb` | Figure 4: anisotropy probability density of localized states |
| `fig5.ipynb` | Figure 5: semiclassical trajectories with the Wigner time delay |
| `mathematica/potential_reconstruction.wl` | Numerical reconstruction of the potential; writes the tables in `data/` |
| `data/` | Tables of the potential used in Figure 2 |

## Usage

Python 3.9 or newer is required.

```
pip install -r requirements.txt
jupyter notebook
```

Open a notebook from the main folder of the repository and run all its cells. Each one saves the corresponding
figure as a PDF file in the same folder. The notebooks are independent of each other.

The tables in `data/` are included, so Mathematica is not needed to produce Figure 2. To compute them again
(existing files are overwritten), open `mathematica/potential_reconstruction.wl` in Mathematica and evaluate it,
or run

```
wolframscript -file mathematica/potential_reconstruction.wl
```

## Data

Each file has two tab-separated columns, $\phi$ and $U(\phi)$, for $-6\leq\phi\leq-4$ in steps of $0.002$.

| File | $\tilde\rho_\infty$ | $\eta$ | $\gamma$ | $k$ |
|---|---|---|---|---|
| `r4e3g10k1.txt` | 4 | 3 | 10 | 1 |
| `r25e2g3k1.txt` | 2.5 | 2 | 3 | 1 |
| `r10e3g5k1.txt` | 10 | 3 | 5 | 1 |

The initial condition is $\alpha(\phi=0)=10$. It is arbitrary, and it only fixes the origin of $\phi$.

## Conventions

- Units $\hbar=c=G=1$, so that $\mathcal K=8\pi$, and fiducial volume $v_0=1$.
- $\tilde\rho_\phi(\alpha)=\tilde\rho_\infty+\eta\,\mathrm{sech}^2(\gamma\alpha)$ and $\omega=\sqrt{k^2+\tilde\rho_\infty}$.
- The collapse corresponds to decreasing $\alpha$ and to positive frequency modes, $e^{i\omega\alpha}$.
- $\tau=-\partial_\omega\arg S$, with $S$ the transmission or reflection amplitude. A negative $\tau$ is a delay of the collapse.

## License

MIT, see `LICENSE`.
