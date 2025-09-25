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
    spacing: 2.1em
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

#let bpsi = $bra(psi)$
#let kpsi = $ket(psi)$
#let bphi = $bra(phi)$
#let kphi = $ket(phi)$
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
