#set page(paper: "a4")
#set heading(numbering: "1.1")
#set text(
  font: "New Computer Modern",
  size: 11pt,
)
#set par(justify: true, first-line-indent: (amount: 12pt, all: true))
#let p = par.with(first-line-indent: 0pt)
#set list(indent: 10pt)
#set figure(placement: auto)

#let dd = $dagger.double$

#include("Cover/cover.typ")

#counter(page).update(1)
#set page(numbering: "1")

Transition state theory (TST) allows to determine the rate constant of reactions using spectroscopic measurements of the reactants and of the transition state. This model will here be applied to the reaction
$
  "S"_((g)) + "O"_(2(g)) -> "SO"_((g)) + "O"_((g))
$
#p[in order to obtain its rate constant from $500 "[K]"$ to $1500 "[K]"$.]

= Analytical computation of the rate constant

Using transition state theory, it is obtained that the rate constant $k(T)$ can be written as
$
  k(T) = frac(k_B T, h) frac(z^dagger.double, z_S^* z_(O_2)^*) N_A macron(V)^° exp(- frac(Delta U_0^dagger.double, R T))
$
#p([with $k_B$ Boltzmann's constant, $T$ the temperature, $h$ Planck's constant, $z^dagger.double$ the molar partition function of the transition state, $z^*_S$ and $z^*_(O_2)$ the molar partition functions of the reactants, $N_A$ Avogadro's constant, $macron(V)^0$ the molar standard volume, $Delta U^dagger.double_0$ the activation energy at $0$ K, and $R = N_A k_B$. The rate constant is here given in $"m"^3 "mol"^(-1) "s"^(-1)$.])

As it is assumed that the degrees of freedom are independent, the partition function can be written as the product of the partition functions associated with each degree of freedom, which gives
$
  z^* = z_("trans") z_("rot") z_("vib") z_("el") z_("nucl").
$

In the following, each contribution will be considered separately.

== Translational contribution

It is known that the molar translational partition function is given by
$
  z_("trans") = frac((2 pi m k_B T)^(3/2) macron(V)^°, h^3).
$

Thus, one has
$
  k_("trans") = frac(k_B T, h) frac(z^dagger.double_("trans"), z_(S, "trans")^* z_(O_2, "trans")^*) N_A macron(V)^° = N_A frac(h^2, sqrt(k_B T) (2 pi)^(3/2)) ( frac(m_dagger.double, m_S m_(O_2)) )^(3/2) \
$
#p([with $k_("trans")$ the translational contribution to $k$.])

== Rotational contribution

At high temperatures, it can be assumed that the rotational partition function is given by
$
  z_("rot") = T / ( sigma theta_("rot"))
$
#p([with])
$
  theta_("rot") = frac(planck^2, 2 I k_B)
$
#p([with $I$ the moment of inertia of the molecule, and $sigma$ the symmetry number of the molecule. This last variable is $1$ if the molecule is heteronuclear, and $2$ if it is homonuclear.])

As a single atom cannot rotate, the sulfur atom does not need to be taken into account here. The rotational contribution is then given by
$
  k_("rot") = frac(2 I_dagger.double, I_(O_2)).
$

The moment of inertia of the dioxygen can be computed easily, as
$
  I_(O_2) = mu R^2 = frac(m_O (R_(O_2)("O - O"))^2, 2)
$
#p([with $mu$ the reduced mass of the molecule, $R$ the interatomic distance of the atoms, and $m_O$ the mass of an oxygen atom.])

For the transition state, let us consider that the origin of the axis is at the center oxygen. The coordinate of the sulfur atom is thus $x = - R ("S - O")$, and the one of the second oxygen atom is $x = R ("O - O")$. The coordinate of the center of mass $x_(c m)$ is then obtained via
$
  x_(c m) = frac(m_0 R("O - O") - m_S R("S - O"), m_S + 2 m_O).
$

The moment of inertia of the transition state is then
$
  I_dd = m_S (x_(c m) + R("S - O"))^2 + m_O x_(c m)^2 + m_O (R("O - O") - x_(c m))^2.
$

Finally, the rotational contribution to the rate constant is 
$
  k_("rot") = 4 frac(m_S (x_(c m) + R("S - O"))^2 + m_O x_(c m)^2 + m_O (R("O - O") - x_(c m))^2, m_O (R_(O_2)("O - O"))^2)
$

== Vibrational contribution

The vibrational wave function associated to a single vibrational normal mode of frequency $nu$ is given by
$
  z_("vib") = frac(1, 1 - exp(- theta_("vib") / T))
$
#p([with])
$
  theta_("vib") = frac(h nu, k_B).
$

The vibrational contribution is then
$
  k_("vib") = frac(1 - exp(- theta_(O_2, "vib") / T), product_(i = 1)^3 (1 - exp(- theta_(dd, i, "vib") / T)))
$
#p([as the transition state has three normal modes.])

#pagebreak()
== Electronic contribution

The electronic partition function is given by
$
  z_("el") = sum_(xi_e) g_(xi_e) exp( - epsilon_(xi_e) / (k_B T))
$
#p([with $g_(xi_e)$ the degeneracy associated to the level $xi_e$, and $epsilon_(xi_e)$ the energy associated to the same level.])

For the sulfur atom, the ground state, and the two first excited states are considered. For the dioxygen, only the ground state and the first excited state are taken into account. Finally, for the excited state, only the ground state is considered.

Moreover, as the energy is measured with respect to the ground state of the atom or molecule, $epsilon_(xi_1) = 0$. The electronic contribution is then
$
  k_("el") = frac(g_(dd, 1 e), (g_(S, 1 e) + g_(S, 2 e) exp(- epsilon_(S, 2 e)/ (k_B T)) + g_(S, 3 e) exp(- epsilon_(S, 3 e) / (k_B T))) (g_(O_2, 1 e) + g_(O_2, 2 e) exp(- epsilon_(O_2, 2 e)/ (k_B T))) )
$

== Nuclear contribution

The energy needed to excite the nucleus of the atoms is extremely large compared to the energy at play here. The energy levels of the nucleus then do not play any role here.

== Complete rate constant

The rate constant of the reaction can then be written as
$
  k(T) = k_("trans") k_("rot") k_("vib") k_("el") exp(- frac(Delta U_0^dd, R T))
$
#p[with each contribution given above.]

= Numerical results

Using the expression of the rate constant of the reaction derived previously, it is possible to obtain numerical values of $k(T)$. This was realized using Python. Moreover, Arrhenius' law was fitted on the obtained data, and the resulting values of the parameters were compared with experimental data.

Selected values of the rate constant are shown in @tab, and @fig displays its values for the entire interval $500$ [K] - $1500$ [K]. The obtained values for the parameters in Arrhenius' law are $A =  7.390892 times 10^4 quad ["m"^3 "mol"^(-1) "s"^(-1)]$ and $E_a = 3.303252 times 10^4 quad ["J" "mol"^(-1)]$, with Arrhenius' law being
$
  k(T) = A exp( - E_a / (R T)).
$

Experimental values from Miyoshi et al. are $A = 1.511522 times 10^7 quad ["m"^3 "mol"^(-1) "s"^(-1)]$ and $E_a = 1.53 times 10^4 quad ["J" "mol"^(-1)]$ @miyoshia.KineticsMechanismReaction1996. While the activation energy obtained with TST is of the same order as the measured one, the prefactor is not. This reflects the approximations inherent to the simplified description of the transition state, which underestimate the speed of the reaction.

#figure(
table(columns: 2,
table.header([Temperature $"[K]"$], [Rate constant $["m"^3 "mol"^(-1) "s"^(-1)]$]), 
align: center,
[$500.0$], [$5.663 times 10^1$],
[$700.0$], [$3.254 times 10^2$],
[$900.0$], [$9.419 times 10^2$],
[$1100.0$], [$1.969 times 10^3$],
[$1300.0$], [$3.422 times 10^3$],
[$1500.0$], [$5.294 times 10^3$],
),
caption: "Selected values of the rate constant."
)<tab>

#figure(
  image("figures/TST_Arrhenius.svg"),
  caption: "The rate constant of the reaction as a function of the temperature as obtained with transition state theory (TST), as well as Arrhenius' law fitted onto the data."
)<fig>

#place.flush()
#bibliography("bib.bib")