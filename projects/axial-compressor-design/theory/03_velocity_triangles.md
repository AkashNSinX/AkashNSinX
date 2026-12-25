# 3. Velocity Triangles

## Rotor inlet
Absolute inlet velocity is defined by axial velocity `Vx` and inlet angle `alpha1`:

\[
V_{\theta1}=V_x\tan\alpha_1
\]

The relative velocity is the vector difference between absolute velocity and blade speed:

\[
W_{\theta1}=V_{\theta1}-U
\]

## Rotor exit
The Euler equation determines the required exit whirl for the specified work:

\[
V_{\theta2}=V_{\theta1}+\frac{\Delta h_0}{U}
\]

The rotor-exit absolute and relative flow angles follow from:

\[
\alpha_2=\tan^{-1}(V_{\theta2}/V_x)
\]

\[
\beta_2=\tan^{-1}((V_{\theta2}-U)/V_x)
\]

## Stator
The stator removes or changes the rotor-exit swirl while diffusing the flow and recovering static pressure. The starter code lets the user specify a desired stator-exit mean-line angle `alpha3`. Setting it to zero represents an idealized zero-exit-swirl target; actual stator deviation and losses are not modelled.

## What to review
- Rotor relative-flow turning (`beta1` to `beta2`)
- Stator absolute-flow turning (`alpha2` to `alpha3`)
- Diffusion and adverse pressure gradients
- Incidence and deviation at both blade rows
- Tip clearance, leakage, secondary flows and endwall effects

A velocity triangle is a kinematic description; it does not by itself prove that the blade row can achieve the required turning efficiently or stably.
