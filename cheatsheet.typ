#set page(
  paper: "us-letter",
  margin: (top: 0.55in, rest: 0.25in),
  header: [
    PHYS 370 Cheatsheet
    #h(1fr)
    Krishnan Shankar
  ],
)

#set text(
  font: "New Computer Modern",
  size: 8pt,
)

#set par(
    leading: 1em,
)

#let sps = h(0.1in)
#let sp = h(0.25in)
#let spb = h(0.5in)
#let next = [#linebreak() #h(0.25in)]

#let hbar = $planck.reduce$

Constants:
#sps
$h = 6.626 times 10^(-34)$ J s
#sp
$hbar = h / (2 pi) = 1.055 times 10^(-34)$ J s
#sp
$m_e = 9.11 times 10^(-31)$ kg
#sp
$g = 2.0023$ (g-factor)

Schrodinger Equation:
#sps
$- hbar^2 / (2m) (partial^2 psi (x)) / (partial x^2) + U (x) psi (x) = E psi (x)$
#spb
Free Particle ($U (x) = 0$)
#sps
$- hbar^2 / (2m) (partial^2 psi (x)) / (partial x^2) = E psi (x)$

Plane Wave (Definite Momentum, Momentum Eigenstate):
#sps
$psi_k (x) = A e^(i k x)$
#sp
$rho_k = hbar k$
#sp
$E_k = (rho_k)^2 / (2 m) = (hbar^2 k^2) / (2 m)$

Infinite Square Well:
#sps
$U (x) = 0 "if" 0 < x < L ", else" infinity$
#sp
$psi_n (x) = A sin ((n pi x) / L) "if" 0 < x < L ", else" 0$
#sp
$angle.l psi_m, psi_n angle.r = 0 "if" m eq.not n$
#sp
$A = sqrt(2 / L)$
#sp
$E_n = (hbar^2 pi^2 n^2) / (2 m L^2)$

Electron Spin:
#sps
$psi_s = a psi_arrow.t + b psi_arrow.b$
#sp
$angle.l psi_arrow.t, psi_arrow.t angle.r = angle.l psi_arrow.b, psi_arrow.b angle.r = 1$
#sp
$angle.l psi_arrow.t, psi_arrow.b angle.r = angle.l psi_arrow.b, psi_arrow.t angle.r = 0$
#sp
$arrow(mu) = g e / (2 m_e c) arrow(s)$
#sp
$mu_B = (e hbar) / (2 m_e c) = 9.274 times 10^(-28)$ J/G
#next
$E_B = - arrow(mu) dot arrow(B) = plus.minus 1/2 g mu_B B$ ($-$ is aligned with $B$, $+$ is anti-aligned)
#sp
$mu_B / h = 1.4 "MHz/G"$
#sp
$Delta E_B / h = g mu_B B = (2.8 "MHz/G") dot B$
