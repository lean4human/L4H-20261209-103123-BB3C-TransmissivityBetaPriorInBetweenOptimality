# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    In-between-state optimality for Bayesian transmissivity sensing with a beta prior

## Original statement

    For a single-mode pure-loss channel with transmissivity $\tau$, use the beta prior with shape parameters $\alpha,\beta>0$. At mean photon number $\bar n>0$, the phased in-between probe of Eqs. (27)–(29) is
    $$
    |\Phi_{\bar n,\phi}\rangle
    =e^{i\phi\hat n}\left(\sqrt{m-\bar n}\,|m-1\rangle
    +\sqrt{1-m+\bar n}\,|m\rangle\right),\qquad m=\lceil\bar n\rceil.
    $$
    
    Here $\hat n$ is the photon-number operator and $\phi\in\mathbb R$. The expression reduces to a Fock state up to global phase at integer $\bar n$. For every such prior and mean photon number, and every normalized pure input $\psi$ of finite Fock support with mean photon number $\bar n$, does some phase $\phi$ satisfy $\operatorname{MMSE}_{\alpha,\beta}(\Phi_{\bar n,\phi})\le\operatorname{MMSE}_{\alpha,\beta}(\psi)$?

## Source or original work

    Boyu Zhou, Boulat A. Bash, Saikat Guha and Christos N. Gagatsos, Bayesian minimum mean square error for transmissivity sensing, arXiv:2304.05539v1, 12 April 2023. Journal DOI 10.1103/PhysRevResearch.5.043033. Section VI, printed p. 6, the paragraph after Eq. (39), and Section VII, printed p. 7, the paragraph beginning “We note that for the beta prior PDF”. The channel and Bayes risk are in Eqs. (2), (7) and (11), p. 2. The prior is Eq. (16), p. 3. The probe and phase convention are in Eqs. (27)–(29) and (33)–(34), pp. 4–5.

## Definitions and assumptions

    The channel takes a single bosonic mode as input. Its environment starts in vacuum and is traced out at the output. The density on $[0,1]$ is $P_{\alpha,\beta}(\tau)=\tau^{\alpha-1}(1-\tau)^{\beta-1}/B(\alpha,\beta)$, with $B(\alpha,\beta)=\Gamma(\alpha)\Gamma(\beta)/\Gamma(\alpha+\beta)$. For any $N\in\mathbb N$, a competitor $\psi=\sum_{k=0}^N\psi_k|k\rangle$ has $\sum_{k=0}^N|\psi_k|^2=1$ and $\sum_{k=0}^N k|\psi_k|^2=\bar n$. Let $\rho_\psi(\tau)$ be its pure-loss output from Eq. (11). The risk is
    $$
    \operatorname{MMSE}_{\alpha,\beta}(\psi)
    =\inf_{H=H^*}\int_0^1
    P_{\alpha,\beta}(\tau)\,
    \operatorname{tr}\!\left[\rho_\psi(\tau)(H-\tau I)^2\right]\,d\tau.
    $$
    
    The infimum ranges over bounded self-adjoint observables $H$ on the full single-mode Fock space $\ell^2(\mathbb N;\mathbb C)$. The paper's phase covariance argument makes the in-between probe's MMSE independent of $\phi$.
