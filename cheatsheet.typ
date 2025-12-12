#import "@preview/quill:0.7.2": *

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
  leading: 1.3em,
  spacing: 2.1em,
)

#let sps = h(0.1in)
#let sp = h(0.25in)
#let spb = h(0.5in)
#let next = [#linebreak() #h(0.25in)]

#let hbar = $planck.reduce$

#let bra(psi) = $angle.l #psi|$
#let ket(psi) = $|#psi angle.r$
#let braket(phi, psi) = $angle.l #phi|#psi angle.r$

#let op(A) = $hat(#A)$
#let mat(..params) = math.mat(delim: "[", ..params)

#let braopket(phi, A, psi) = $angle.l #phi|op(#A)|#psi angle.r$
#let braopketspecial(phi, A, psi) = $angle.l #phi|#A|#psi angle.r$

#let expect(A) = $angle.l op(#A) angle.r$
#let expectspecial(A) = $angle.l #A angle.r$

#let comm(A, B) = $[op(#A), op(#B)]$
#let commspecial(A, B) = $[#A, #B]$

#let tp = $times.circle$

#let diag(title, ..params) = box(
  inset: 0.5em,
)[
  #align(center)[
    #title
    \
    #quantum-circuit(scale: 75%, circuit-padding: 0pt, ..params)
  ]
]

#let bpsi = $bra(psi)$
#let kpsi = $ket(psi)$
#let bphi = $bra(phi)$
#let kphi = $ket(phi)$
#let kchi = $ket(chi)$
#let bchi = $bra(chi)$
#let bn = $bra(n)$
#let kn = $ket(n)$
#let bnp1 = $bra(n + 1)$
#let knp1 = $ket(n + 1)$
#let bnm1 = $bra(n - 1)$
#let knm1 = $ket(n - 1)$
#let balpha = $bra(alpha)$
#let kalpha = $ket(alpha)$
#let bH = $bra(H)$
#let kH = $ket(H)$
#let bV = $bra(V)$
#let kV = $ket(V)$
#let bu = $bra(u)$
#let ku = $ket(u)$
#let bv = $bra(v)$
#let kv = $ket(v)$
#let bw = $bra(w)$
#let kw = $ket(w)$
#let bx = $bra(x)$
#let kx = $ket(x)$
#let by = $bra(y)$
#let ky = $ket(y)$
#let bz = $bra(z)$
#let kz = $ket(z)$
#let b0 = $bra(0)$
#let k0 = $ket(0)$
#let b1 = $bra(1)$
#let k1 = $ket(1)$
#let bpx = $bra(plus x)$
#let kpx = $ket(plus x)$
#let bmx = $bra(minus x)$
#let kmx = $ket(minus x)$
#let bpy = $bra(plus y)$
#let kpy = $ket(plus y)$
#let bmy = $bra(minus y)$
#let kmy = $ket(minus y)$

#let kpxa = $ket(plus x_A)$
#let kpxb = $ket(plus x_B)$
#let kmxa = $ket(minus x_A)$
#let kmxb = $ket(minus x_B)$
#let kpxy = $ket(plus y_A)$
#let kpyb = $ket(plus y_B)$
#let kmya = $ket(minus y_A)$
#let kmyb = $ket(minus y_B)$

#let b00 = $bra(0 0)$
#let b01 = $bra(0 1)$
#let b10 = $bra(1 0)$
#let b11 = $bra(1 1)$
#let bpxpx = $bra(plus x plus x)$
#let bpxmx = $bra(plus x minus x)$
#let bmxpx = $bra(minus x plus x)$
#let bmxmx = $bra(minus x minus x)$
#let bpypy = $bra(plus y plus y)$
#let bpymy = $bra(plus y minus y)$
#let bmypy = $bra(minus y plus y)$
#let bmymy = $bra(minus y minus y)$

#let k00 = $ket(0 0)$
#let k01 = $ket(0 1)$
#let k10 = $ket(1 0)$
#let k11 = $ket(1 1)$
#let kpxpx = $ket(plus x plus x)$
#let kpxmx = $ket(plus x minus x)$
#let kmxpx = $ket(minus x plus x)$
#let kmxmx = $ket(minus x minus x)$
#let kpypy = $ket(plus y plus y)$
#let kpymy = $ket(plus y minus y)$
#let kmypy = $ket(minus y plus y)$
#let kmymy = $ket(minus y minus y)$

#let kpsip = $ket(Psi^+)$
#let kpsim = $ket(Psi^-)$
#let kphip = $ket(Phi^+)$
#let kphim = $ket(Phi^-)$

#let bkphipsi = $braket(phi, psi)$
#let bkpsiphi = $braket(psi, phi)$
#let bk0psi = $braket(0, psi)$
#let bk1psi = $braket(1, psi)$
#let bk0phi = $braket(0, phi)$
#let bk1phi = $braket(1, phi)$
#let bkpsi0 = $braket(psi, 0)$
#let bkpsi1 = $braket(psi, 1)$
#let bkphi0 = $braket(phi, 0)$
#let bkphi1 = $braket(phi, 1)$
#let bkpxpsi = $braket(plus x, psi)$
#let bkpsipx = $braket(psi, plus x)$
#let bkmxpsi = $braket(minus x, psi)$
#let bkpsimx = $braket(psi, minus x)$
#let bkpypsi = $braket(plus y, psi)$
#let bkpsipy = $braket(psi, plus y)$
#let bkmypsi = $braket(minus y, psi)$
#let bkpsimy = $braket(psi, minus y)$

#let kvi = $ket(v_i)$
#let bvi = $bra(v_i)$
#let bkvipsi = $braket(v_i, psi)$
#let bkpsivi = $braket(psi, v_i)$

Constants:
#sps
$h = 6.626 times 10^(-34)$ J s
#sp
$hbar = h / (2 pi) = 1.055 times 10^(-34)$ J s
#sp
$m_e = 9.11 times 10^(-31)$ kg
#sp
$g = 2.0023$ (g-factor)
#sp
$e = 1.6 times 10^(-19)$ C

Schrodinger Equation:
#sps
$- hbar^2 / (2m) (partial^2 Psi (x)) / (partial x^2) + U (x) Psi (x) = E Psi (x)$
#spb
Free Particle ($U (x) = 0$)
#sps
$- hbar^2 / (2m) (partial^2 Psi (x)) / (partial x^2) = E Psi (x)$

Plane Wave (Definite Momentum, Momentum Eigenstate):
#sps
$Psi_k (x) = A e^(i k x)$
#sp
$rho_k = hbar k$
#sp
$E_k = (rho_k)^2 / (2 m) = (hbar^2 k^2) / (2 m)$

Infinite Square Well:
#sps
$U (x) = 0 "if" 0 < x < L ", else" infinity$
#sp
$Psi_n (x) = A sin ((n pi x) / L) "if" 0 < x < L ", else" 0$
#sp
$angle.l Psi_m, Psi_n angle.r = 0 "if" m eq.not n$
#sp
$A = sqrt(2 / L)$
#sp
$E_n = (hbar^2 pi^2 n^2) / (2 m L^2)$

Electron Spin:
#sps
$Psi_s = a Psi_arrow.t + b Psi_arrow.b$
#sp
$angle.l Psi_arrow.t, Psi_arrow.t angle.r = angle.l Psi_arrow.b, Psi_arrow.b angle.r = 1$
#sp
$angle.l Psi_arrow.t, Psi_arrow.b angle.r = angle.l Psi_arrow.b, Psi_arrow.t angle.r = 0$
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

Dirac:
#sps
$kpsi = alpha#k0 + beta#k1 $
#sp
$P_0 = |alpha|^2 = alpha^* alpha$
#sp
$P_1 = |beta|^2 = beta^* beta$
#sp
$kpsi = cos (theta / 2)#k0 + e^(i phi) sin (theta / 2)#k1$
#sp
$ket(plus.minus x) = 1/sqrt(2) (k0 plus.minus k1)$
#sp
$ket(plus.minus y) = 1/sqrt(2) (k0 plus.minus i k1)$
#next
$kpsi^dagger = bpsi$
#sp
$bkpsiphi = integral_(-infinity)^infinity psi^* (x) phi (x) d x$ (always real)
#sp
$kpsi = sum_(i = 1)^n c_i#kvi$
#sp
$c_i = bkvipsi$
#sp
$kpsi_x = mat(bkpxpsi; bkmxpsi)$
#sps
$kpsi_y = mat(bkpypsi; bkmypsi)$

Operators:
#sps
$op(I) = mat(1, 0; 0, 1)$
#sp
$op(sigma)_x = mat(0, 1; 1, 0)$
#sps
$op(sigma)_x#k0 = k1$, $op(sigma)_x#k1 = k0$
#sp
$op(sigma)_y = mat(0, -i; i, 0)$
#sps
$op(sigma)_y#k0 = i#k1$, $op(sigma)_y#k1 = -i#k0$
#sp
$op(sigma)_z = mat(1, 0; 0, -1)$
#sps
$op(sigma)_z#k0 = #k0$, $op(sigma)_z#k1 = -#k1$
#next
$op(x) = x$
#sps
$op(rho) = - i hbar partial / (partial x)$
#sp
Convert #kpsi to #kphi: $op(A) = #kphi bpsi$
#sp
$op(A)_(i j) = braopket(v_i, A, v_j)$
#sps
$op(A) = mat(braopket(0, A, 0), braopket(0, A, 1); braopket(1, A, 0), braopket(1, A, 1))$
#sp
Hermitian: $op(A)^dagger = op(A)$
#sp
Unitary: $op(U)^dagger = op(U)^(-1)$, $op(U) op(U)^dagger = op(I)$

Rabi Oscillations:
#sps
$op(H) (t) = op(H)_0 + op(H)' (t)$
#sp
$op(H)_0 = (op(rho)^2) / (2 m) + op(V)$ (bare)
#sp
$op(H)' (t) = - e op(arrow(epsilon)) (arrow(r), t) dot arrow(r)$ (perturbation)
#sps
$op(arrow(epsilon)) (arrow(r), t) = E_0 arrow(epsilon) cos(k z - omega t)$ (amplitude $E_0$, direction $arrow(epsilon)$)
#next
$op(H)' (t) = - e E_0 cos(k z - omega t) arrow(epsilon) dot arrow(r) = - (e E_0) / 2 mat(braopketspecial(0, arrow(epsilon) dot arrow(r), 0), braopketspecial(0, arrow(epsilon) dot arrow(r), 1); braopketspecial(1, arrow(epsilon) dot arrow(r), 0), braopketspecial(1, arrow(epsilon) dot arrow(r), 1)) = 1/2 mat(0, hbar Omega; hbar Omega^*, 0) = (hbar Omega) / 2 op(sigma)_x$ (RWA, $w approx w_(0 1) = E_(0 1) / hbar$, $Omega$ real)
#sps
$Omega = - (e E_0) / hbar braopketspecial(0, arrow(epsilon) dot arrow(r), 1)$ (Rabi frequency)
#sps
$t = "pulse" / Omega$

Time-dependent Rabi Oscillations: $ket(psi (t)) = c_0 (t)#k0 + c_1 (t)#k1$
#sp
Starting at #k0:
#sps
$c_0 (t) = ( cos ((Omega' t) / 2) - i delta / Omega' sin ((Omega' t) / 2) ) e^(i delta t / 2)$
#sp
$c_1 (t) = - i Omega / Omega' sin ((Omega' t) / 2) e^(- i delta t / 2)$
#next
$delta = omega - omega_(0 1)$ (Detuning)
#sps
$Omega' = sqrt(Omega^2 + delta^2)$ (Generalized Rabi frequency)
#sp
$P_0 (t) = |c_0 (t)|^2 = cos^2 ((Omega' t) / 2) + (delta / Omega')^2 sin^2 ((Omega' t) / 2)$
#sps
$P_1 (t) = |c_1 (t)|^2 = (Omega / Omega')^2 sin^2 ((Omega' t) / 2)$

Larmor Precession:
#sps
$kpsi = 1/sqrt(2) (k0 + e^(i phi)#k1) = 1/sqrt(2) (k0 + e^(- i omega_(0 1) t)#k1)$, so changing $omega_(0 1)$ changes the rate of precession and performs $op(sigma)_z$

Far-detuned Rabi Oscillations:
#sps
$|delta| >> Omega$
#sp
$Delta_(0 (+),1(-)) = plus.minus Omega^2 / (4 delta) = plus.minus Delta/2$ (angular frequency shift)
#sps
$Delta = Delta_0 - Delta_1 = 2 Delta_(0,1)$
#sp
$op(H)_"shift" = hbar/2 mat(Delta, 0; 0, -Delta) = (hbar Delta) / 2 op(sigma)_z$

Errors:
#sps
Bit-flip: $T_1$ is decay time from #k0 to #k1 or #k0 to #k1
#sp
Phase-flip: $T_2^*$ is decay time from #kpx to #kmx or #kpy to #kmy or ...
#sp
$T_2^* <= 2 T_1$

Ramsey Sequence:
#sps
$kpsi = #k0 -> (pi/2 "pulse") -> kpx -> ("wait") -> (pi/2 "pulse") -> "measure Z"$ ($kpsi = #k1$ means phase flip happened)

Expectation:
#sps
$expect(A) = braopket(psi, A, psi)$
#spb
Uncertainty:
#sps
$Delta A = sqrt(expectspecial(op(A)^2) - expect(A)^2)$
#sp
Heisenberg Uncertainty Principle:
#sps
$Delta A Delta B >= 1/2 |expectspecial(comm(A, B))|$
#sp
$Delta x Delta rho >= hbar / 2$


Functions:
#sps
$f(op(A)) = sum_(n = 0)^infinity a_n op(A)^n$ (Taylor series)
#sp
$e^(a op(A)) = op(I) + a op(A) + a^2 / 2! op(A)^2 + ...$
#spb
Diagonal Operators:
#sps
$op(A) = sum_i a_i#kvi bvi$
#sp
$f(op(A)) = sum_i f(a_i)#kvi bvi$

Unitary Transformation (Change of Basis):
#sps
$op(U)_(u -> v) = mat(braket(v_1, u_1), braket(v_1, u_2); braket(v_2, u_1), braket(v_2, u_2))$
#sp
$ket(psi_v) = op(U)_(u -> v) ket(psi_u)$ (for states)
#sp
$op(A)_v = op(U)_(u -> v) op(A)_u op(U)_(u -> v)^dagger$ (for operators)

Commutator:
#sps
$comm(A, B) = op(A) op(B) - op(B) op(A)$
#sp
If $comm(A, B) = 0$ (they commute), then $op(A) op(B) = op(B) op(A)$
#sp
Parallel operators commute, orthogonal operators don't commute
#next
$comm(A, B) = - comm(B, A)$
#sp
$commspecial(op(A), op(B) + op(C)) = comm(A, B) + comm(A, C)$
#sp
$commspecial(op(A), op(B) op(C)) = op(B) comm(A, C) + comm(A, B) op(C)$
#sp
$comm(x, rho) = - i hbar x partial / (partial x) + i hbar partial / (partial x) x = i hbar op(I)$

Mixed States: "statistical mixture" of eigenstates due to uncertainty (lack of classical information) from operation/measurement errors

Density Operator:
#sps
$op(rho) = kpsi bpsi$
#sp
$expect(A) = sum_(i,j = 1)^n braopket(v_j, rho, v_i) op(A)_(i j) = sum_(j = 1)^n braopketspecial(v_j, op(rho) op(A), v_j) = "Tr"(op(rho) op(A))$
#spb
Purity:
#sps
$gamma = "Tr"(op(rho)^2)$ ($gamma = 1$ means pure, $gamma < 1$ means mixed)
#next
For Mixed States:
#sps
$op(rho) = 1/2 (op(I) + arrow(S) dot arrow(sigma))$
#sps
$arrow(sigma) = op(sigma)_x op(x) + op(sigma)_y op(y) + op(sigma)_z op(z)$
#sps
$arrow(S) =$ Bloch vector ($|arrow(S)| = 1$ means pure, $|arrow(S)| < 1$ means mixed)

Coherence:
#sps
$op(rho)_(i j) eq.not 0$ for all $i eq.not j$ (#k0 and #k1 are not coherent)
#spb
Fidelity:
#sps
$F = braopket(psi_t, p, psi_t)$ (where $ket(psi_t)$ is the target state and $op(p)$ describes the actual state)

Projective Measurement:
#sps
$op(P)_0 = k0 b0 = mat(1, 0; 0, 0)$
#sps
$op(P)_1 = k1 b1 = mat(0, 0; 0, 1)$
#sp
$P_n = braopket(psi, P_n, psi) = |braket(n, psi)|^2 = "Tr"(op(P_n)#kpsi bpsi)$
#sp
$op(sigma)_z = op(P)_0 - op(P)_1$
#sp
$ket(psi') = (op(P) kpsi) / sqrt(braopket(psi, P, psi))$

Positive Operator-Valued Measure (POVM) for non-orthogonal states:
#sps
$op(E)_m = "a set of positive operators"$
#sp
$P_m = "Tr"(op(E)_m op(p))$
#sp
$sum_m op(E)_m = op(I)$
#next
To distinguish between $kpsi$ and $kphi$ with $|bkpsiphi| = cos(theta)$:
#sps
$op(E)_1 = (op(I)-kphi bphi) / (1 + bkpsiphi) = (op(I)-kphi bphi) / (1 + cos(theta))$
#sp
$op(E)_2 = (op(I)-kpsi bpsi) / (1 + bkpsiphi) = (op(I)-kpsi bpsi) / (1 + cos(theta))$
#sp
$op(E)_3 = op(I) - op(E)_1 - op(E)_2$
#next
To make weak measurements ($epsilon << 1$):
#sps
$op(E)_0 = k0 b0 + (1 - epsilon)#k1 b1$
#sps
$op(E)_1 = epsilon#k1 b1$
#sp
$P_(E_0 = 0) = 1$
#sps
$P_(E_0 = 1) = 1 - epsilon$
#sps
$P_(E_1 = 0) = 0$
#sps
$P_(E_1 = 1) = epsilon$
#sp
$ket(psi') approx kpsi$

Gates:
#sps
Bit flip: $U_"NOT" = op(sigma)_x = mat(0, 1; 1, 0)$
#sp
Bit rotation: $U_eta = mat(cos(eta/2), - i sin(eta/2); - i sin(eta/2), cos(eta/2))$
#sp
Phase flip: $U_"phase-flip" = op(sigma)_z = mat(1, 0; 0, -1)$
#sp
Phase shift: $U_gamma = mat(1, 0; 0, e^(i gamma))$
#next
S-gate: $U_S = U_(gamma = pi/2) = mat(1, 0; 0, i)$
#sp
T-gate: $U_T = U_(gamma = pi/4) = mat(1, 0; 0, e^(i pi/4))$
#sp
Hadamard: $U_H = 1/sqrt(2) (op(sigma)_x + op(sigma)_z) = 1/sqrt(2) mat(1, 1; 1, -1)$,
$ket(psi') = (alpha + beta) / sqrt(2)#k0 + (alpha - beta) / sqrt(2)#k1$

Z-Y Decomposition:
#sps
$e^(- i theta op(U)) = cos(theta op(I)) - i sin(theta op(U))$ (if $op(U)^2 = op(I)$)
#sp
$U = e^(i a) R_z (b) R_y (c) R_z (d)$ (single-qubit gate sequences can be compressed into fewer gates)
#next
$R_x (gamma) = mat(cos(gamma/2), - i sin(gamma/2); - i sin(gamma/2), cos(gamma/2)) = e^(i gamma/2 op(sigma)_x)$
#sps
$R_y (gamma) = mat(cos(gamma/2), - sin(gamma/2); sin(gamma/2), cos(gamma/2)) = e^(- i gamma/2 op(sigma)_y)$
#sps
$R_z (gamma) = mat(e^(- i gamma/2), 0; 0, e^(i gamma/2)) = e^(- i gamma/2 op(sigma)_z)$
#sp
$R_n (gamma) = e^(- i gamma/2 op(n) dot arrow(sigma))$ (generic rotation about axis $hat(n)$)

#pagebreak()

Tensor Product:
#sps
$kphi = a#k0 + b#k1 = mat(a; b)$
#sps
$kchi = c#k0 + d#k1 = mat(c; d)$
#sps
$kphi tp kchi = kphi#kchi = a c#k00 + a d#k01 + b c#k10 + b d#k11 = mat(a c; a d; b c; b d)$
#next
$kpsi = mat(a; b; c; d)$
#sp
Product State (Separable): $a d = b c$
#sp
Entangled State (Non-separable, one particle's state affects the other particle's state): $a d eq.not b c$

Operators:
#sps
$(op(A) tp op(B))#kpsi = op(A) op(B)#kpsi = op(A) op(B)(kphi#kchi) = op(A)#kphi tp op(B)#kchi = op(A)#kphi op(B)#kchi$
#sp
$op(A) tp op(B) = mat(a_11 op(B), a_12 op(B); a_21 op(B), a_22 op(B)) = mat(a_11 b_11, a_11 b_12, a_12 b_11, a_12 b_12; a_11 b_21, a_11 b_22, a_12 b_21, a_12 b_22; a_21 b_11, a_21 b_12, a_22 b_11, a_22 b_12; a_21 b_21, a_21 b_22, a_22 b_21, a_22 b_22)$

Transverse-Field Ising Model (TFIM):
#sps
$op(H) ~ Omega (op(sigma)_x^A + op(sigma)_x^B) + J op(sigma)_z^A op(sigma)_z^B = Omega (mat(0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0) + mat(0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0)) + J mat(1, 0, 0, 0; 0, -1, 0, 0; 0, 0, -1, 0; 0, 0, 0, 1) = mat(J, Omega, Omega, 0; Omega, -J, 0, Omega; Omega, 0, -J, Omega; 0, Omega, Omega, J) = J mat(1, g, g, 0; g, -1, 0, g; g, 0, -1, g; 0, g, g, 1)$
#sp
$g = Omega / J$
#next
$op(H)#kpxa#kpxb = 1/2 mat(1 + 2 g; -1 + 2 g; -1 + 2 g; 1 + 2 g)$
#sp
If $g = 1/2$, $op(H)#kpxa#kpxb = k00 + k11$
#sp
If $g = -1/2$, $op(H)#kpxa#kpxb = k01 + k10$

Dipole-Dipole Interaction:
#sps
$arrow(op(sigma)) = op(sigma)_x arrow(x) + op(sigma)_y arrow(y) + op(sigma)_z arrow(z)$
#sp
$op(H)_"DDI" = mu^2 / r^3 (arrow(op(sigma))^A dot arrow(op(sigma))^B - 3 op(sigma)_z^A op(sigma)_z^B) = mu^2 / r^3 (op(sigma)_x^A op(sigma)_x^B + op(sigma)_y^A op(sigma)_y^B - 2 op(sigma)_z^A op(sigma)_z^B) = mat(-2, 0, 0, 0; 0, 2, 2, 0; 0, 2, 2, 0; 0, 0, 0, -2)$
#next
Eigenenergies:
#sps
$mu^2 / r^3 {4, -2, -2, 0}$
#sp
Eigenstates:
#sps
$kphi_1 = 1/sqrt(2) (k01 + k10)$
#sps
$kphi_2 = k00$
#sps
$kphi_3 = k11$
#sps
$kphi_4 = 1/sqrt(2) (k01 - k10)$

Bell States:
#sps
$kphip = 1/sqrt(2) (k00 + k11)$
#sps
$kphim = 1/sqrt(2) (k00 - k11)$
#sps
$kpsip = 1/sqrt(2) (k01 + k10)$
#sps
$kpsim = 1/sqrt(2) (k01 - k10)$
#sp
GHZ States: N qubits (repeat or alternate)

Density Matrix:
#sps
$op(rho)_"tot" = kpsi bpsi$
#sp
Partial Trace:
#sps
$op(rho)_B = "Tr"_A (op(rho)_"tot") = braopket(0_A, rho_"tot", 0_A) + braopket(1_A, rho_"tot", 1_A)$
#sp
$op(rho)_A = "Tr"_B (op(rho)_"tot") = braopket(0_B, rho_"tot", 0_B) + braopket(1_B, rho_"tot", 1_B)$
#next
If the partial traces are mixed, the qubits are entangled (the total state can still be pure)
#spb
Fidelity:
#sps
$F = braopket(psi_t, p_A, psi_t)$ (where

Measurement:
#sps
$kpsi = alpha#k00 + beta#k01 + gamma#k10 + delta#k11$
#sp
$op(P_1) tp op(I) kpsi = k1#b1 tp op(I) (alpha#k00 + beta#k01 + gamma#k10 + delta#k11) = gamma#k10 + delta#k11 = #k1 tp (gamma#k0 + delta#k1)$
#next
$P_1 = braopketspecial(psi, op(P_1) tp op(I), psi) = |gamma|^2 + |delta|^2$
#sp
Post-measurement state:
#sps
$ket(psi') = (op(P_1) tp op(I)#kpsi) / sqrt(P_1) = 1/sqrt(|gamma|^2 + |delta|^2) [#k1 tp (gamma#k0 + delta#k1)]$

Gates:
#sps
$U_"CNOT" = k00#b00 + k01#b01 + k10#b11 + k11#b10 = mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0)$
#sp
$U_"CZ" = mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, -1)$
#sp
$U_"CH" = mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1/sqrt(2), 1/sqrt(2); 0, 0, 1/sqrt(2), -1/sqrt(2))$
#sp
$U_"SWAP" = mat(1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1)$

No-cloning Theorem:
#sps
No $U$ exists for $U (kpsi tp kchi) = kpsi tp kpsi$ for all $kpsi$, so communication needs both Local Operations and Classical Communication (LOCC)

Quantum Harmonic Oscillator:
#sps
$arrow(F) = - k arrow(x)$
#sp
$V = 1/2 k x^2$
#sp
$op(H) = (op(rho)^2) / (2 m) + 1/2 k op(x)^2$
#sp
$omega = sqrt(k / m)$
#sp
$psi_n (x) = 1 / sqrt(2^n n!) ((m omega) / (pi hbar))^(1/4) e^(- (m omega x^2) / (2 hbar)) H_n (sqrt((m omega) / hbar) x)$
#sp
$E_n = hbar omega (n + 1/2)$
#next
$H_n (x) = (-1)^n e^(x^2) (d^n / d x^n) e^(- x^2)$ (Hermite polynomials)

Ladder Operators:
#sps
Annihilation:
$op(a) = sqrt((m omega) / (2 hbar)) (op(x) + i / (m omega) op(rho))$
#sps
Creation:
$op(a)^dagger = sqrt((m omega) / (2 hbar)) (op(x) - i / (m omega) op(rho))$
#sp
$op(a)#kn = sqrt(n)#knm1$
#sps
$op(a)^dagger#kn = sqrt(n + 1)#knp1$
#sps
$op(n) = op(a)^dagger op(a)$
#sps
$op(n)#kn = n#kn$
#next
Creation adds one quanta of energy, annihilation operator removes
#sp
$op(H) = hbar omega (op(n) + 1/2)$
#sp
Coherent State:
$op(a)#kalpha = alpha#kalpha$
#sp
$kalpha = e^(- abs(alpha)^2 / 2) sum_(n = 0)^infinity (alpha^n) / sqrt(n!)#kn$

Photons:
#sps
$kpsi = alpha#kH + beta#kV$ (horizontal/vertical polarization)
#sp
$U_"BS"#kpsi tp kpsi = kphip$ (50/50 beam splitter with half waveplate creates Bell state)

Neutral Atoms:
#sps
$V (r) = - (k e^2) / r$
#sp
$k = 1 / (4 pi epsilon_0) = 8.99 times 10^9$ $"N" dot "m"^2 "/" "C"^2$
#sp
$E_n = - (m_e k^2 e^4) / (2 hbar^2) 1 / n^2$  (energy levels get closer)
#sp
Also, orbital and magnetic DOFs
#next
Hyperfine (dipole-dipole) interactions create 4 levels in $n = 1$, of which 2 are used: $k0 = #ket($F = 0, m_F = 0$)$ and $k1 = #ket($F = 1, m_F = 0$)$ (ignoring other $m_F$)
#next
Laser cooling: Slow atoms using red-detuned light from all directions, which opposes atom motion due to Doppler shift ($Delta f = plus.minus (v / c) f_0$)
#next
Optical traps: Use laser $I (r) = I_0 e^(- 2 r^2 "/" w_0^2)$ to create bowl-shaped potential, called optical dipole trap (ODT) or optical tweezer when waist $w_0 lt.approx 1 mu m$
#next
Rydberg states: Excite atom to high $n$ to get 2-qubit gates via Rydberg blockade (one atom prevents excitation of another atom), scales as $U = c_6 / r^6$

Trapped Ions:
#sps
$arrow(F) = q arrow(E)$ (charged particle in E-field)
#sps
$arrow(E) approx - arrow(r)$ (trap)
#sps
$arrow(Delta) dot arrow(E) = rho / epsilon_0$ $arrow.r$ $2 (partial E_r) / (partial r) = - (partial E_z) / (partial z)$ $arrow.r$ $arrow(E)_z approx arrow(z)$
#sps
Use time-dependent field for 3D (RF Paul trap)
#next
MS Gate: Uses 2 lasers $omega_01 plus.minus delta$ and 2-photon resonance so that $k00 arrow.r 1/sqrt(2) (k00 + i#k11)$ and $k11 arrow.r 1/sqrt(2) (k00 - i#k11)$, $k01$ and $k10$ are unchanged
#next
The gate fidelity depends on the number of ions in the system, since more ions means more motional modes that can interfere with the gate operation

Superconducting Qubits:
#sps
$U_C = 1/2 C V^2 = q^2 / (2 C)$
#sps
$U_L = 1/2 L I^2 = phi^2 / (2 L)$
#sp
$E_"tot" = U_C + U_L = q^2 / (2 C) + phi^2 / (2 L)$
#sp
Since $q$ and $phi$ are canonical conjugates, $comm(phi, q) = i hbar op(I)$
#next
The circuit needs to be cold and have no resistance (superconducting) to avoid energy loss
#sp
Josephson Junction Energy:
#sps
$E (phi) = - E_J cos(phi)$
#next
$E_"tot" = q^2 / (2 C) + phi^2 / (2 L) - E_J cos(phi)$ (this new term creates anharmonicity, allowing the system to act like a harmonic oscillator with only 2 levels)

#diag(
  "Bell State Preparation",
  lstick(k0), $H$, ctrl(1), 1, rstick(kphip, n: 2),
  [\ ],
  lstick(k0), 1, targ(), 1,
)
#diag(
  "CNOT",
  lstick(kpsi), ctrl(1), 1,
  [\ ],
  lstick(kphi), targ(), 1,
)
#diag(
  "CNOT",
  lstick(kpsi), $H$, targ(), $H$, 1,
  [\ ],
  lstick(kphi), $H$, ctrl(-1), $H$, 1,
)
#diag(
  "CNOT",
  lstick(kpsi), 1, ctrl(1), 1,
  [\ ],
  lstick(kphi), $H$, ctrl(), $H$, 1,
)
#diag(
  "CZ",
  lstick(kpsi), ctrl(1), 1,
  [\ ],
  lstick(kphi), ctrl(), 1,
)
#diag(
  "SWAP",
  lstick(kpsi), swap(1), 1,
  [\ ],
  lstick(kphi), swap(-1), 1,
)
#diag(
  "SWAP",
  lstick(kpsi), ctrl(1), targ(), ctrl(1), 1,
  [\ ],
  lstick(kphi), targ(), ctrl(-1), targ(), 1,
)

#pagebreak()

#diag(
  "SWAP",
  lstick(kpsi), 1, ctrl(1), $H$, ctrl(1), $H$, ctrl(1), 1, 1,
  [\ ],
  lstick(kphi), $H$, ctrl(-1), $H$, ctrl(-1), $H$, ctrl(-1), $H$, 1,
)
#diag(
  "Teleportation",
  lstick(kchi), ctrl(1), $H$, 1, meter(target: 2), setwire(0),
  [\ ],
  lstick(kphip, n: 2), targ(), 1, meter(target: 1), setwire(0),
  [\ ],
  3, $op(sigma)_x$, $op(sigma)_z$, rstick(kchi),
)
#diag(
  "Repeater",
  lstick(kphip, n: 2), 2, $R_1 = op(sigma)_z$, rstick(kphip, n: 4),
  [\ ],
  1, ctrl(1), $H$, meter(target: -1), setwire(0),
  [\ ],
  lstick(kphip, n: 2), targ(), 1, meter(target: 1), setwire(0),
  [\ ],
  3, $R_2 = op(sigma)_x$, 1,
)

Deutsch-Jozsa Algorithm:
There is an function that takes an $n$-bit bitstring and outputs a single bit.
The algorithm is either constant (always outputs 0 or always outputs 1) or balanced (outputs 0 for half the inputs and 1 for the other half).
Normally, determining which type the algorithm is requires $2^(n-1) + 1$ queries in the worst case, but we can do it with 1 query using a quantum computer.
#next
Data Qubits:
#sps
$kchi = k0^(tp n)$
#sp
Target Qubit:
#sps
$kphi = k1$
#sp
$#kpsi = kchi tp kphi = k0^(tp n)#k1$
#sp
Oracle:
#sps
$op(U_f): kphi arrow.r phi xor f(chi)$
#next
Hadamard Transform:
#sps
$ket(psi') = op(H)^(tp n)#kchi tp op(H)#kphi$
#sp
Oracle:
#sps
$ket(psi'') = op(U_f) ket(psi')$
#sp
If the final $kchi = k0^(tp n)$, then $f$ is constant; else, $f$ is balanced.

QFT:
#sps
$kpsi = kx = ket(x_(n - 1)) tp ket(x_(n - 2)) tp ... tp ket(x_0)$
#sp
$ket(psi') = ket(X) = 1/sqrt(2^n) (k0 + e^(2 pi i 0.x_(n - 1))#k1) tp (k0 + e^(2 pi i 0.x_(n - 2) x_(n - 1)))#k1) tp ... tp (k0 + e^(2 pi i 0.x_0 x_1 ... x_(n - 2) x_(n - 1)))#k1)$
#next
$0.x_0 x_1 x_2 = x_0 / 2 + x_1 / 4 + x_2 / 8$
#sp
$R_k = mat(1, 0; 0, e^((2 pi i "/" 2^k)))$
#sps
$R_1 = op(sigma)_z$

Shor's Algorithm:
#next
Order Finding:
#sps
$x^r = a N + 1 = 1 " " (mod N)$ where $x$ and $N$ are given, and we must pick $a$ to make the equation true.
#next
Phase Estimation:
#sps
We want to measure the angle in the eigenvalue of a specific eigenvector of $U$.
#sp
$op(U) ket(phi_k) = e^(2 pi i theta_k) ket(phi_k)$
#sps
$op(U)^m ket(phi_k) = e^(2 pi i theta_k m) ket(phi_k)$
#next
$kpsi = k0^(tp n)#kphi$
#sp
$ket(psi') = op(H)^(tp n) tp op(I)^(tp m)#kpsi = 1/sqrt(2^n) sum_(x = 0)^(2^n - 1) #kx#kphi$
#sp
$ket(psi'') = 1/sqrt(2^n) sum_(x = 0)^(2^n - 1) #kx (op(U)^x#kphi) = (1/sqrt(2^n) sum_(x = 0)^(2^n - 1) e^(2 pi i theta x)#kx)#kphi$
#next
$ket(psi''') = op("QFT"^(-1)) ket(psi_"data") = sum_(k = 0)^(2^n - 1) (1 / 2^n) sum_(x = 0)^(2^n - 1) e^((2 pi i x) / 2^n (k - 2^n theta)) ket(k)$

Grover's Algorithm Oracle:
#sps
$f(x) = 1$ for bit strings that are solutions, $f(x) = 0$ otherwise.
#sp
Oracle: $kx ket(q) arrow.r kx ket(q xor f(x))$
#sp
$kpsi = k0^(tp n)#k1$
#next
$ket(psi') = op(H)^(tp n) tp op(H)#kpsi = 1/sqrt(2^n) sum_(x = 0)^(2^n - 1) #kx tp 1/sqrt(2) (k0 - k1)$
#sp
If $f(x) = 1$, $ket(psi'') = - #kx 1/sqrt(2) (k0 - k1)$
#sps
Else, $ket(psi'') = #kx 1/sqrt(2) (k0 - k1)$
#sp
$op(O)#kx = (-1)^(f(x))#kx$

Grover Iteration:
#sps
$op(G) = (2#kpsi#bpsi - op(I)) op(O)$
#sp
Oracle, then Hadamard Transform, then conditional phase shift $kx arrow.r -#kx$ if $x eq.not 0$, then Hadamard Transform again
#next
$N =$ \# of items
#sps
$M =$ \# of solutions
#sp
$ket(phi_0) = 1/sqrt(N - M) sum_(x_0) ket(x_0)$
#sps
$ket(phi_1) = 1/sqrt(M) sum_(x_1) ket(x_1)$
#sp
$kpsi = sqrt((N - M) / N) ket(phi_0) + sqrt(M / N) ket(phi_1) = cos(theta / 2) ket(phi_0) + sin(theta / 2) ket(phi_1)$
#next
$op(G) = mat(cos(theta), - sin(theta); sin(theta), cos(theta))$
#sp
$op(G)#kpsi = cos((3 theta) / 2) ket(phi_0) + sin((3 theta) / 2) ket(phi_1)$
#sp
$op(G)^k#kpsi = cos((2 k + 1) / 2 theta) ket(phi_0) + sin((2 k + 1) / 2 theta) ket(phi_1)$
#sp
If $k = cos^(-1) (sqrt((N - M) / N))$, then $op(G)^k#kpsi approx ket(phi_1)$

Error Correction:
#sps
3-qubit bit-flip code:
#sps
$P("no flip") = (1 - p)^3$
#sp
$P("one flip") = 3 p (1 - p)^2$
#sp
$P("two flips") = 3 p^2 (1 - p)$
#sp
$P("three flips") = p^3$
#next
Phase Flips:
#sps
Use Hadamard gates before and after bit-flip code to convert phase flips to bit flips
#next
Shor Code:
#sps
$ket(0_L) = 1/sqrt(8) (ket(000) + ket(111)) tp (ket(000) + ket(111)) tp (ket(000) + ket(111))$
#sp
$ket(1_L) = 1/sqrt(8) (ket(000) - ket(111)) tp (ket(000) - ket(111)) tp (ket(000) - ket(111))$

#diag(
    "Deutsch-Jozsa Algorithm",
    lstick(k0), $H$, mqgate(
        $U_f$,
        n: 5,
        width: 6em,
        inputs: (
            (qubit: 0, n: 4, label: $chi$),
            (qubit: 4, n: 1, label: $phi$),
        ),
        outputs: (
            (qubit: 0, n: 4, label: $chi$),
            (qubit: 4, n: 1, label: $phi xor f(chi)$),
        ),
    ), $H$, meter(),
    [\ ],
    lstick(k0), $H$, 1, $H$, meter(),
    [\ ],
    lstick(k0), $H$, 1, $H$, meter(),
    [\ ],
    lstick(k0), $H$, 1, $H$, meter(),
    [\ ],
    lstick(k1), $H$, 2, setwire(0),
)
#diag(
    "Deutsch-Jozsa Algorithm with Balanced Oracle",
    lstick(k0), $H$, slice(stroke: (paint: black, thickness: .5pt, dash: "dashed")), 1, ctrl(4), 4, slice(stroke: (paint: black, thickness: .5pt, dash: "dashed")), $H$, meter(),
    [\ ],
    lstick(k0), $H$, $X$, 1, ctrl(3), 2, $X$, $H$, meter(),
    [\ ],
    lstick(k0), $H$, 3, ctrl(2), 2, $H$, meter(),
    [\ ],
    lstick(k0), $H$, $X$, 3, ctrl(1), $X$, $H$, meter(),
    [\ ],
    lstick(k1), $H$, 1, targ(), targ(), targ(), targ(), 1, setwire(0),
)
#diag(
    "Quantum Fourier Transform (QFT)",
    lstick($ket(x_0)$), $H$, $R_2$, $R_3$, 3, rstick($phi = 0.x_0 x_1 x_2$),
    [\ ],
    lstick($ket(x_1)$), 1, ctrl(-1), 1, $H$, $R_2$, 1, rstick($phi = 0.x_1 x_2$),
    [\ ],
    lstick($ket(x_2)$), 2, ctrl(-2), 1, ctrl(-1), $H$, rstick($phi = 0.x_2$),
)
#diag(
    "Phase Estimation (Shor's Algorithm)",
    lstick(k0), $H$, 2, ctrl(3), mqgate(
        $"QFT"^(-1)$,
        n: 3,
        width: 4em,
    ), meter(),
    [\ ],
    lstick(k0), $H$, 1, ctrl(2), 2, meter(),
    [\ ],
    lstick(k0), $H$, ctrl(1), 3, meter(),
    [\ ],
    lstick($kphi$), nwire(3), $U^(2^0)$, $U^(2^1)$, $U^(2^2)$, 1, setwire(0),
)
#diag(
    "Bit-Flip Code",
    lstick(kpsi, n: 3), mqgate(
        "One Error",
        n: 3,
        width: 4em,
    ), ctrl(3), 1, ctrl(4), 1, $op(sigma)_x$, rstick(kpsi, n: 3),
    [\ ],
    3, ctrl(2), 2, $op(sigma)_x$, 1,
    [\ ],
    5, ctrl(2), $op(sigma)_x$, 1,
    [\ ],
    lstick(k0), 1, targ(), targ(), 2, meter(target: -3), setwire(0),
    [\ ],
    lstick(k0), 3, targ(), targ(), meter(target: -4), setwire(0),
)
