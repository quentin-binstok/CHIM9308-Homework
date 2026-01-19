import numpy as np
import matplotlib.pyplot as plt

# ===============
# Data
# ===============

S = {
    "m": 32.07 / 1000,  # kg/mol
    "g1e": 5,  # -
    "g2e": 3,  # -
    "g3e": 1,  # -
    "eps_el_2": 0.0491 * 10 ** (-19),  # J
    "eps_el_3": 0.0711 * 10 ** (-19),  # J
}

O2 = {
    "m": 32 / 1000,  # kg/mol
    "R": 0.120752 * 10 ** (-9),  # m
    "nu": 1580.2 * 100,  # m-1
    "g1e": 3,  # -
    "g2e": 2,  # -
    "eps_el_2": 0.982 * 10 ** (-19),  # J
}

T_state = {
    "m": S["m"] + O2["m"],
    "RSO": -0.135 * 10 ** (-9),  # m, x = 0 taken at the center oxygen
    "ROO": 0.125 * 10 ** (-9),  # m
    "nu": np.array([1000, 520, 520]) * 100,  # m-1
    "g1e": 1,  # -
}

Delta_U = 23.4 * 1000  # J / mol

h = 1.0546 * 10 ** (-34)
hbar = h / (2 * np.pi)
kb = 1.3807 * 10 ** (-23)
Na = 6.0221 * 10 ** (23)


# ===============
# Rate constant
# ===============


def k_translation(T: np.array) -> np.array:
    return (Na * h**2 * T_state["m"] ** (3 / 2)) / (
        (kb * T) ** (1 / 2) * (2 * np.pi * S["m"] * O2["m"]) ** (3 / 2)
    )


def k_rotation(T: np.array) -> np.array:
    m_O = O2["m"] / 2
    x_cm = m_O * T_state["ROO"] - S["m"] * T_state["RSO"] / (S["m"] + 2 * m_O)

    numerator = 4 * (
        S["m"] * (x_cm - T_state["RSO"]) ** 2
        + m_O * x_cm**2
        + m_O * (T_state["ROO"] - x_cm) ** 2
    )

    denominator = m_O * O2["R"]

    return (numerator / denominator) * np.ones_like(T)


def k_vibration(T: np.array) -> np.array:
    numerator = 1 - np.exp(-h * O2["nu"] / (kb * T))

    denominator = np.ones_like(T)
    for nu in T_state["nu"]:
        denominator *= 1 - np.exp(-h * nu / (kb * T))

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
