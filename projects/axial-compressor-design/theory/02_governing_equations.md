# 2. Governing Equations

## Annulus geometry
For tip and hub radii `r_t` and `r_h`:

\[
A = \pi(r_t^2-r_h^2)
\]

The model uses the arithmetic mean radius:

\[
r_m = \frac{r_t+r_h}{2}
\]

## Rotor speed
\[
\omega = \frac{2\pi N}{60}, \qquad U=\omega r_m
\]

where `N` is shaft speed in revolutions per minute.

## Isentropic total-temperature relation
For a perfect gas with constant specific heat ratio:

\[
\frac{T_{03s}}{T_{01}} =
\left(\frac{P_{03}}{P_{01}}\right)^{(\gamma-1)/\gamma}
\]

For a specified total-to-total efficiency:

\[
\eta_{tt} = \frac{T_{03s}-T_{01}}{T_{03}-T_{01}}
\]

Therefore:

\[
T_{03}=T_{01}+\frac{T_{01}\left(PR_{tt}^{(\gamma-1)/\gamma}-1\right)}{\eta_{tt}}
\]

The code treats `cp` as constant and calculates:

\[
\Delta h_0 = c_p(T_{03}-T_{01})
\]

## Euler turbomachinery equation
For a rotor:

\[
\Delta h_0=U_2V_{\theta 2}-U_1V_{\theta 1}
\]

At constant mean radius, `U_1 = U_2 = U`:

\[
\Delta h_0=U(V_{\theta 2}-V_{\theta 1})
\]

For zero inlet pre-whirl:

\[
V_{\theta 2}=\frac{\Delta h_0}{U}
\]

## Velocity components and flow angles
\[
V=\sqrt{V_x^2+V_\theta^2}, \qquad
\alpha=\tan^{-1}\left(\frac{V_\theta}{V_x}\right)
\]

\[
W_\theta=V_\theta-U,\qquad
W=\sqrt{V_x^2+W_\theta^2}
\]

\[
\beta=\tan^{-1}\left(\frac{W_\theta}{V_x}\right)
\]

Angles in the implementation use `atan2` and are reported in degrees.

## Dimensionless stage parameters
Flow coefficient:

\[
\phi=\frac{V_x}{U}
\]

Work/loading coefficient:

\[
\psi=\frac{\Delta h_0}{U^2}
\]

A common simplified repeating-stage mean-line reaction estimate for constant axial velocity is:

\[
R \approx \frac{1}{2}-\frac{V_{\theta 1}+V_{\theta 2}}{2U}
\]

This expression depends on the adopted station and sign conventions. It is a diagnostic estimate, not a substitute for a full rotor/stator thermodynamic and velocity-triangle assessment.

## First-order mass-flow estimate
\[
\dot m \approx \rho_{01} A V_x,\qquad
\rho_{01}=\frac{P_{01}}{RT_{01}}
\]

This approximation uses inlet total-condition density as a proxy for inlet static density. A more accurate calculation must obtain static pressure and temperature from inlet Mach number and total-to-static relations.
