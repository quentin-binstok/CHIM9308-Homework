import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit

# ===============
# Data
# ===============

e = 1.6022 * 10 ** (-19)  # elementary charge
h = 6.6261 * 10 ** (-34)
hbar = h / (2 * np.pi)
kb = 1.3807 * 10 ** (-23)
Na = 6.0221 * 10 ** (23)
c = 2.9979 * 10**8

S = {
    "m": 32.07 / 1000 / Na,  # kg
    "g1e": 5,  # -
    "g2e": 3,  # -
    "g3e": 1,  # -
    "eps_el_2": 0.0491 * e,  # J
    "eps_el_3": 0.0711 * e,  # J
}

O2 = {
    "m": 32 / 1000 / Na,  # kg
    "R": 0.120752 * 10 ** (-9),  # m
    "nu": 1580.2 * 100,  # m-1
    "g1e": 3,  # -
    "g2e": 2,  # -
    "eps_el_2": 0.982 * e,  # J
}

T_state = {
    "m": S["m"] + O2["m"],
    "RSO": -0.135 * 10 ** (-9),  # m, x = 0 taken at the center oxygen
    "ROO": 0.125 * 10 ** (-9),  # m
    "nu": np.array([1000, 520, 520]) * 100,  # m-1
    "g1e": 1,  # -
}

Delta_U = 23.4 * 1000  # J / mol

# ===============
# Rate constant
# ===============


def k_translation(T: np.array) -> np.array:
    return (Na * h**2 * T_state["m"] ** (3 / 2)) / (
        (kb * T) ** (1 / 2) * (2 * np.pi * S["m"] * O2["m"]) ** (3 / 2)
    )


def k_rotation(T: np.array) -> np.array:
    m_O = O2["m"] / 2
    x_cm = (m_O * T_state["ROO"] - S["m"] * T_state["RSO"]) / (S["m"] + 2 * m_O)

    numerator = 4 * (
        S["m"] * (x_cm + T_state["RSO"]) ** 2
        + m_O * x_cm**2
        + m_O * (T_state["ROO"] - x_cm) ** 2
    )

    denominator = m_O * O2["R"] ** 2

    return (numerator / denominator) * np.ones_like(T)


def k_vibration(T: np.array) -> np.array:
    numerator = 1 - np.exp(-h * c * O2["nu"] / (kb * T))

    denominator = np.ones_like(T)
    for nu in T_state["nu"]:
        denominator *= 1 - np.exp(-h * c * nu / (kb * T))

    return numerator / denominator


def k_electronic(T: np.array) -> np.array:
    return 1 / (
        (
            S["g1e"] * np.ones_like(T)
            + S["g2e"] * np.exp(-S["eps_el_2"] / (kb * T))
            + S["g3e"] * np.exp(-S["eps_el_3"] / (kb * T))
        )
        * (O2["g1e"] * np.ones_like(T) + O2["g2e"] * np.exp(-O2["eps_el_2"] / (kb * T)))
    )


def rate_constant(T: np.array) -> np.array:
    return (
        k_translation(T)
        * k_rotation(T)
        * k_vibration(T)
        * k_electronic(T)
        * np.exp(-Delta_U / (Na * kb * T))
    )


# =============
# Output
# =============


def graph():
    T = np.linspace(450, 1550, 1000)
    k = rate_constant(T)

    def arrhenius(x, A, Ea):
        return A * np.exp(-Ea / (Na * kb * x))

    popt, pcov = curve_fit(
        arrhenius,
        T,
        k,
        p0=[np.max(k), 1],
    )

    print("Arrhenius: A = {:3e}, Ea = {:3e}".format(popt[0], popt[1]))

    # A_exp = 1.511522 * 10**7
    # Ea_exp = 1.53 * 10**4

    fig, ax = plt.subplots(figsize=(10, 7))
    ax.plot(T, k, label="Rate constant from TST")
    ax.plot(T, arrhenius(T, *popt), "--", label="Arrhenius fitting")
    # ax.plot(T, arrhenius(T, A_exp, Ea_exp), "--", label="Experimental data")
    # ax.set_yscale("log")
    ax.set_xlim(450, 1550)
    ax.set_xticks(np.linspace(500, 1500, 11))
    ax.grid()
    ax.legend(fontsize=16)
    ax.set_xlabel(r"Temperature $[\rm K]$", fontsize=16)
    ax.set_ylabel(r"Rate constant $[\rm{m}^3 \rm{mol}^{-1} \rm{s}^{-1}]$", fontsize=16)
    ax.tick_params(axis="both", which="major", labelsize=12)
    ax.tick_params(axis="both", which="minor", labelsize=12)
    plt.savefig("TST_Arrhenius.svg")


def table():
    T_values = np.linspace(500, 1500, 6)
    k_values = rate_constant(T_values)

    print("Temperature, rate constant")
    for i in range(len(T_values)):
        print("[${}$], [${:.3e}$],".format(T_values[i], k_values[i]))


if __name__ == "__main__":
    graph()
    table()
