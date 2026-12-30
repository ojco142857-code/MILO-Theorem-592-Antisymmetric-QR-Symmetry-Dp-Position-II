import Teorema592SimetriaDp

/-!
# Verificación estructural del Teorema #592 de MILO (`simetria_Dp_posII_qr`)
Lean 4.36.0 + Mathlib (import mínimo `Mathlib.Tactic.Ring`), 0 `sorry`, 0 `sorryAx`, sin `native_decide`.
-/

namespace MILO.Teorema592

open CuadradosMagicos3x3.Nivel3

/-- Forma explícita de `D_p(Rp, Ip, ep, S, J, T, K)`. -/
def Dp (Rp Ip ep S J T K : ℤ) : ℤ :=
  ep * Ip * (T * S + K * J) + Rp * (K * S - T * J)

/-- Teorema #592 del Índice Maestro de MILO (`simetria_Dp_posII_qr`). -/
theorem teorema_592_simetria_Dp_posII_qr (Rp Ip ep S J T K : ℤ) :
    Dp Rp Ip ep S J T K = -Dp Rp Ip (-ep) T K S J :=
  simetria_Dp_posII_qr Rp Ip ep S J T K

/-- Motor 1: carácter involutivo de la transformación `(ep, S, J, T, K) ↦ (-ep, T, K, S, J)`. -/
theorem motor1_involucion_doble (Rp Ip ep S J T K : ℤ) :
    Dp Rp Ip (-(-ep)) S J T K = Dp Rp Ip ep S J T K ∧
    Dp Rp Ip ep S J T K + Dp Rp Ip (-ep) T K S J = 0 := by
  constructor <;> dsimp [Dp] <;> ring

/-- Motor 2: descomposición en bloque simétrico (`T*S + K*J`) y determinante antisimétrico (`K*S - T*J`). -/
theorem motor2_descomposicion_bilineal (Rp Ip ep S J T K : ℤ) :
    (ep * Ip * (T * S + K * J) = -((-ep) * Ip * (S * T + J * K))) ∧
    (Rp * (K * S - T * J) = -(Rp * (J * T - S * K))) := by
  constructor <;> ring

/-- Motor 3: invariancia exacta del cuadrado `D_p^2` y de la divisibilidad por cualquier entero `d`. -/
theorem motor3_invariancia_cuadrado_y_divisibilidad (Rp Ip ep S J T K d : ℤ) :
    (Dp Rp Ip ep S J T K) ^ 2 = (Dp Rp Ip (-ep) T K S J) ^ 2 ∧
    (d ∣ Dp Rp Ip ep S J T K ↔ d ∣ Dp Rp Ip (-ep) T K S J) := by
  have h := teorema_592_simetria_Dp_posII_qr Rp Ip ep S J T K
  refine ⟨?_, ?_⟩
  · rw [h]; ring
  · rw [h]
    constructor
    · rintro ⟨k, hk⟩; exact ⟨-k, by calc Dp Rp Ip (-ep) T K S J = -(-Dp Rp Ip (-ep) T K S J) := by ring
                                       _ = -(d * k) := by rw [hk]
                                       _ = d * (-k) := by ring⟩
    · rintro ⟨k, hk⟩; exact ⟨-k, by rw [hk]; ring⟩

/-- Motor 4: testigo numérico no nulo `(3, 2, 1, 5, 1, 7, 2)` (`Dp = 83`, transformado `-83`) y necesidad del cambio de signo `ε_p ↦ -ε_p`. -/
theorem motor4_testigo_y_necesidad_signo :
    Dp 3 2 1 5 1 7 2 = 83 ∧
    Dp 3 2 (-1) 7 2 5 1 = -83 ∧
    Dp 3 2 1 7 2 5 1 = 65 ∧
    Dp 3 2 1 7 2 5 1 ≠ -Dp 3 2 1 5 1 7 2 := by
  dsimp [Dp]
  decide

/-- Teorema Maestro del Teorema #592 de MILO. -/
theorem teorema_maestro_592 :
    (∀ Rp Ip ep S J T K : ℤ, Dp Rp Ip ep S J T K = -Dp Rp Ip (-ep) T K S J) ∧
    (∀ Rp Ip ep S J T K : ℤ, Dp Rp Ip ep S J T K + Dp Rp Ip (-ep) T K S J = 0) ∧
    (∀ Rp Ip ep S J T K d : ℤ,
      (Dp Rp Ip ep S J T K) ^ 2 = (Dp Rp Ip (-ep) T K S J) ^ 2 ∧
      (d ∣ Dp Rp Ip ep S J T K ↔ d ∣ Dp Rp Ip (-ep) T K S J)) ∧
    (Dp 3 2 1 5 1 7 2 = 83 ∧ Dp 3 2 (-1) 7 2 5 1 = -83 ∧ Dp 3 2 1 7 2 5 1 = 65) := by
  refine ⟨teorema_592_simetria_Dp_posII_qr,
          fun Rp Ip ep S J T K => (motor1_involucion_doble Rp Ip ep S J T K).2,
          motor3_invariancia_cuadrado_y_divisibilidad,
          ⟨motor4_testigo_y_necesidad_signo.1,
           motor4_testigo_y_necesidad_signo.2.1,
           motor4_testigo_y_necesidad_signo.2.2.1⟩⟩

#print axioms teorema_592_simetria_Dp_posII_qr
#print axioms motor1_involucion_doble
#print axioms motor2_descomposicion_bilineal
#print axioms motor3_invariancia_cuadrado_y_divisibilidad
#print axioms motor4_testigo_y_necesidad_signo
#print axioms teorema_maestro_592

end MILO.Teorema592
