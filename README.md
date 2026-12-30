# Teorema #592 de MILO (`simetria_Dp_posII_qr`)

## Español

**Simetría antisimétrica $q \leftrightarrow r$ de $D_p$ en Posición II ($\omega_p = -1$) bajo $(S, J) \leftrightarrow (T, K)$ y $\varepsilon_p \mapsto -\varepsilon_p$**

- **Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Identificador Lean 4:** `CuadradosMagicos3x3.Nivel3.simetria_Dp_posII_qr`
- **Fuente en MILO:** `FORMAL_N3/AuditoriaSeccion8_10.lean` (líneas 83–87)
- **Verificación formal:** Lean 4.36.0 + Mathlib (`Mathlib.Tactic.Ring`), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, solo axiomas estándar (`[propext, Quot.sound]`, sin `Classical.choice`), auditado independientemente con SymPy.

### Enunciado matemático

En la Posición II ($\omega_p = -1$) del Nivel 3 ($N_3$) de MILO, el **Teorema #592** demuestra que para cualesquiera enteros $R_p, I_p, \varepsilon_p, S, J, T, K \in \mathbb{Z}$, la forma diofántica $D_p(R_p, I_p, \varepsilon_p, S, J, T, K) = \varepsilon_p I_p (TS + KJ) + R_p (KS - TJ)$ satisface exactamente $D_p(R_p, I_p, \varepsilon_p, S, J, T, K) = -D_p(R_p, I_p, -\varepsilon_p, T, K, S, J)$. Esto implica la invariancia de $D_p^2$ y de toda divisibilidad $d \mid D_p$ bajo la involución $\tau$, reduciendo a la mitad las configuraciones independientes de signos en Posición II.

### Delimitación honesta del alcance

Este paquete certifica incondicionalmente la antisimetría $D_p \circ \tau = -D_p$ y sus invariantes aritméticos en Posición II. No cierra por sí solo el resto de la Sección 8.10, el cierre global de $N_3$ ni el problema $9/9$ para $\omega(E) \ge 4$.

---

## English

**Antisymmetric $q \leftrightarrow r$ Symmetry of $D_p$ in Position II ($\omega_p = -1$) under $(S, J) \leftrightarrow (T, K)$ and $\varepsilon_p \mapsto -\varepsilon_p$**

- **Author:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Lean 4 identifier:** `CuadradosMagicos3x3.Nivel3.simetria_Dp_posII_qr`
- **MILO source:** `FORMAL_N3/AuditoriaSeccion8_10.lean` (lines 83–87)
- **Formal verification:** Lean 4.36.0 + Mathlib (`Mathlib.Tactic.Ring`), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, standard axioms only (`[propext, Quot.sound]`, no `Classical.choice`), independently audited in SymPy.

### Mathematical Statement

In Position II ($\omega_p = -1$) of Level 3 ($N_3$) of MILO, **Theorem #592** proves that for all integers $R_p, I_p, \varepsilon_p, S, J, T, K \in \mathbb{Z}$, the Diophantine form $D_p(R_p, I_p, \varepsilon_p, S, J, T, K) = \varepsilon_p I_p (TS + KJ) + R_p (KS - TJ)$ satisfies $D_p(R_p, I_p, \varepsilon_p, S, J, T, K) = -D_p(R_p, I_p, -\varepsilon_p, T, K, S, J)$. This yields invariance of $D_p^2$ and of every divisibility $d \mid D_p$ under the involution $\tau$, halving the independent sign configurations in Position II.

### Honest Scope Delimitation

This package unconditionally certifies the antisymmetry $D_p \circ \tau = -D_p$ and its arithmetic invariants in Position II. It does not by itself close the remainder of Section 8.10, global $N_3$, or the general $9/9$ problem for $\omega(E) \ge 4$.

---

## Contenido del paquete (12 archivos canónicos)

1. `Articulo_Cientifico_Teorema_592.pdf` y `Articulo_Cientifico_Teorema_592.tex`
2. `Demostracion_Completa_Teorema_592.pdf` y `Demostracion_Completa_Teorema_592.tex`
3. `Teorema592SimetriaDp.lean` y `Teorema592SimetriaDpVerificado.lean`
4. `README.md`, `VERIFICACION_FINAL_LEAN.txt`, `verificacion_lean_registro.txt`
5. `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`
