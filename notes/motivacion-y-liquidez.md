# Motivación y liquidez: una regla de entrada y una regla de gasto en un presupuesto declarado

```text
documento      = Motivación y liquidez / nota de investigación, 2026-10-14;
                 sin adjudicar resultado a resultado
base           = GTPA v2.2.1 (10.5281/zenodo.23374852): Model 4.10
                 (Budget; D-04, puntos 2 y 3), Definiciones 1.5, 2.4 (el
                 esfuerzo λ_effort|u|², solo como ejemplo de gasto), 2.9
                 (S_total y los costes declarados) y 3.1 (el horizonte T y el
                 signo de la eficacia), Result 3.4 (P_cat, solo para nombrar
                 P_real); la Parte H solo como modelo declarado: Model H.9
                 (presupuesto de tres partes) y Definición H.2 (M5 y la
                 evidencia de M1–M7). UFD v2.0 (10.5281/zenodo.23171454):
                 U-01 (ningún símbolo lleva unidades)
alcance        = un presupuesto escalar declarado b' = αP_real − c; una regla
                 de gasto en un tramo sin entrada; una ley lineal declarada de
                 entrada con retroalimentación. Nada sobre personas
resultado      = SETTLED en los modelos declarados
claims         = NONE (autoridad: el ledger de claims, no publicado)
techo          = FORMAL_LOCAL_CONDITIONAL / NONPROBATIVE
comprobaciones = por máquina el 2026-10-14, una vez, todo de acuerdo (sympy:
                 37; scipy DOP853 en 244 integraciones, aritmética exacta con
                 Fraction en 3000 casos al azar y mpmath: 23; mpmath a 30
                 dígitos: 11; tras la lectura, sympy, scipy LSODA y Fraction:
                 38); una lectura independiente el 2026-10-14: 3 errores
                 reales (con i_c < c, el límite de ML-5 en el plano no
                 contiene la recta i_0 = i_c; ML-2 (c) pedía P_f > 0; la
                 segunda lectura de ML-2 (b) lleva α a 0, contra el α > 0 de
                 ML-1) y 13 puntos menores, los 16 aplicados, ninguno
                 rechazado; no se ha releído; sin Lean; guiones y salidas no
                 publicados, fuera del repositorio
física         = CLOSED     MATH<->GTPA = UNBOUND
productor      = Claude (Anthropic), flujo del líder de teoría
```

**Resultado.** En el presupuesto declarado del Model 4.10, la liquidez es la
reserva `b`; la disciplina se lee como una regla de gasto que no mira la entrada,
y la motivación como una regla de entrada que depende de los resultados
recientes. La disciplina gasta stock, y su cuenta solo pide lo que hay:
sostener un gasto `c` durante un tramo sin entrada de duración `L` exige una
reserva mayor que `cL` al entrar. En general, lo que hace falta es el máximo del
déficit acumulado, no el déficit neto: lo que entra tarde no cuenta. La
motivación es un flujo, y su cuenta pide la ley de lo que vendrá. Con tasas
constantes, una unidad de tasa de entrada vale exactamente `T` unidades de
reserva en un horizonte `T`. Ninguna reserva sustituye a la tasa en un horizonte
infinito, y ninguna tasa posterior sustituye a la reserva en un tramo seco
inicial. Si la entrada se alimenta de sí misma (sube por encima de un umbral
`i_c` y baja por debajo) y el umbral está por debajo del gasto, el límite entre
colapso y crecimiento es exacto. Se crece si y solo si la entrada inicial `i_0`
supera `i_c` y, cuando `i_0 < c`, la reserva supera
`((c − i_c)/ρ)·Λ((i_0 − i_c)/(c − i_c))`, con `Λ(x) = x − 1 − ln x`; esa reserva
tiende a infinito cerca del umbral. Por debajo del umbral se colapsa con
cualquier reserva. Frente a la misma entrada inicial sin retroalimentación, la
retroalimentación salva unos casos y hunde otros, con condiciones exactas.
Frente a la misma entrada media en un horizonte fijo, nunca ayuda: la entrada
uniforme es la que menos reserva pide. El marco no decide qué lectura de la
motivación es la buena: la liquidez solo ve la diferencia entre entrada y
gasto.

## 1. La pregunta

En un presupuesto declarado, ¿qué distinguen la motivación y la disciplina si se
leen como liquidez? La primera, como una entrada que depende de los resultados
recientes; la segunda, como sostener un gasto declarado en un tramo sin entrada.
¿Qué reserva pide cada una? ¿Cuánto vale una tasa de entrada frente a una
reserva? ¿Dónde está el límite entre colapso y crecimiento cuando la entrada se
alimenta de sus propios resultados? ¿Y qué no decide el marco?

## 2. Los modelos declarados

**ML-1 (el presupuesto y las dos reglas).** `DECLARED`. Es el Budget del Model
4.10: `b' = αP_real − c` en `t ≥ 0`, con `b(0) = b_0 > 0`. La **tasa de
entrada** es `i(t) := αP_real(t)` y el **gasto** es `c(t) ≥ 0`, los dos
localmente integrables. `P_real` es el resultado realizado (en GTPA, la lectura
`P_cat` del Result 3.4 sobre el movimiento real, el `P_cat_real` de D-04, puntos
2 y 3; o cualquier resultado declarado), y se declara `P_real ≥ 0`: un `P_cat`
puede ser negativo (anticorrección, Definición 3.1), y esta nota no trata ese
caso. `α` es su conversión en entrada: `α > 0` constante, como en D-04, salvo en
la segunda lectura de ML-2 (b), donde `α(t) ≥ 0` varía y 0 es absorbente. Así,
`i ≥ 0`. `c` es un coste corrido declarado (D-04: el integrando de `S_total`,
Definición 2.9), por ejemplo el esfuerzo `λ_effort|u|²` de una acción sostenida
(Definición 2.4). Con el Model H.9, también puede ser la suma de sus tres tasas,
`c = p_def + p_rep + p_ext`. La **liquidez** es `b`.

**Persistir en `[0, T]`** es `b > 0` en `[0, T]`, y **persistir**, sin más, es
hacerlo para todo `t ≥ 0`. **Colapso** es que `b` llegue a 0 en un tiempo finito
(el modelo se para ahí). **Crecimiento** es `b → ∞`. El **déficit acumulado** es
`D(s) := ∫_0^s (c − i)`, de modo que `b(s) = b_0 − D(s)`. La **reserva mínima** es
`b*(T) := max_{0≤s≤T} D(s) ≥ 0`, y `b*_∞ := sup_{s≥0} D(s)`.

- **Disciplina** (regla de gasto): mantener un gasto declarado `c(t)` en un
  **tramo seco** `[t_1, t_1 + L]` (con `i = 0` ahí), sin que `c` dependa de `i` ni
  de `b` en ese tramo.
- **Motivación** (regla de entrada): una ley en la que la entrada en `t`
  depende de los resultados anteriores, es decir, una retroalimentación. ML-2
  declara una lineal.

`b`, `i` y `c` son cantidades declaradas sin unidades (U-01). Ningún símbolo
tiene lectura física (Definición 1.5): «energía» y «metabólico» serían nombres
de costes declarados (Definición H.2, M5, y Definición 2.9). Tampoco son
dinero; esto lo declara la nota.

**ML-2 (entrada con retroalimentación).** (a) `DECLARED`. Sean `c > 0`
constante, `i_c > 0`, `ρ > 0` e `i_0 ≥ 0`. La entrada cumple `i' = ρ(i − i_c)`
mientras `i > 0`, y 0 es absorbente:

```text
i(t) = max{0, i_c + (i_0 − i_c)·e^{ρt}}      (con i_0 ≥ i_c no hace falta el max)
```

Por encima de `i_c`, la entrada reciente hace crecer la entrada; por debajo, la
hace caer. `i_c` es un equilibrio inestable. La comparación «sin
retroalimentación» es `i ≡ i_0` (`ρ = 0`).
(b) `DECLARED`. Dos lecturas dan la misma `i`. En la primera, `α > 0` es fija y
`P_real' = ρ(P_real − P_c)`, con `P_c > 0` e `i_c = αP_c`: los resultados se
alimentan de sí mismos. En la segunda, `P_real ≡ P̄ > 0` es fijo y
`α' = ρ(α − α_c)`, con `α_c > 0` e `i_c = α_cP̄`: la conversión sube cuando la
entrada reciente supera `i_c`. En las dos, 0 es absorbente (para `P_real` o
para `α`); en la segunda, con `i_0 < i_c`, `α` llega a 0 en el `t_0` de ML-5 (c)
y se queda ahí.
(c) Una derivación. Sean `τ_r > 0`, `k > 1`, `P_f > 0`, `α > 0` fija y
`P_real(0) ≥ 0`. Supongamos que los resultados siguen a la acción con un
retraso, `τ_r·P_real' = A_r − P_real`, y que la acción sigue a los resultados
recientes por encima de un suelo, `A_r = k(P_real − P_f)`. Mientras
`P_real ≥ P_f`, la entrada `i = αP_real` cumple (a) con `ρ = (k − 1)/τ_r` e
`i_c = αkP_f/(k − 1)`. Por debajo de `P_f` (con `A_r = 0`) la entrada decae sin
llegar a 0, pero su total sigue siendo finito. ML-5 (a), (b) y (d) valen igual;
de (c) vale la conclusión (colapso con toda reserva), no las fórmulas.

**Notación.** `b`, `α`, `P_real` y `c` son los del Model 4.10; `i := αP_real` no
tiene símbolo en GTPA. Son locales de esta nota, y no son los objetos de GTPA
que se nombran entre paréntesis: `D`, el déficit acumulado (no el dominio `D`
del Model 4.5, ni la distancia `D` del Model 4.4, ni la `D` del Model 4.11);
`b*(T)` y `b*_∞`, las reservas mínimas; `L`, la duración de un tramo seco (no el
generador ni `(L_η)`); `ρ` e `i_c`, el ritmo y el umbral de la
retroalimentación (no el `r(t)` del Model 4.8, ni los `ρ±` de la Parte H, Model
H.10 y Result H.11, ni la `ρ_t` de U-07); `s*` y `s_1`, momentos críticos; `Λ`;
`Δ_c := c − i_c` y `Δ_0 := i_0 − i_c` (ML-5); en ML-2, `τ_r`, `k` (no la
dimensión `k` de la acción `u ∈ R^k` ni la `k := β/λ_effort` del Model 4.7),
`P_f`, `P_c` (no es `P_cat`), `A_r` (no el campo circulante `A`), `α_c` y `P̄`;
en ML-4 (b), `g`, `G` y `δ`, una entrada añadida, su integral y su tamaño (no la
dirección de elevación `g` de la Definición 2.1, ni la movilidad `G`, ni el
regularizador `δ` de B-07), y en su prueba `m` y `M`, el máximo y el conjunto
donde se alcanza (no la `M` sin índice del Model 4.3); en ML-7 (a), `f`, un
desplazamiento común de entrada y gasto (no la deriva `f0`). `u` es siempre la
acción de GTPA (Definición 2.4). `T` es un horizonte, como en la Definición 3.1.
El Model H.9 escribe `P_total` para el total de sus tres partes; cuando el gasto
se reparte así, ese total es `c`. La nota no usa la base (`J`, `ε`, `G_reg`,
`F_req`): como en el Model 4.10, el presupuesto es una regla declarada encima de
ella.

## 3. Enunciados

| ID | Contenido | Estatus · nivel |
|---|---|---|
| ML-1 | el presupuesto y las dos reglas | `DECLARED` |
| ML-2 | la entrada con retroalimentación | (a), (b) `DECLARED`; (c) la reducción `PROVED` · 2; lo que pasa por debajo de `P_f` `PROVED` · 4, integrado en tres casos · 2 |
| ML-3 | reserva mínima y tramo seco | (a) `PROVED` en D-04 (Model 4.10) · 3; (b) `PROVED` · 2; (c) `PROVED` · 4, los ejemplos · 2; (d) `PROVED` · 4 |
| ML-4 | tasa frente a reserva | (a) `PROVED` · 2; (b) `PROVED` · 4, en 1000 + 500 casos al azar y en dos ejemplos · 2; (c) `PROVED` · 4, en 2000 casos al azar · 2 |
| ML-5 | umbral entre colapso y crecimiento | `PROVED` · 2 |
| ML-6 | con y sin retroalimentación | (a), (b) `PROVED` · 2; (c) `PROVED` · 4, el ejemplo · 2 |
| ML-7 | lo que el marco no decide | (a), (b) `PROVED` · 2; (c) `PROVED` · 4, sobre ML-3 (b) y ML-4 (a), (b); que ninguna regla domine es una lectura, `DECLARED` |

**ML-3 (reserva mínima y tramo seco).** (a) Se persiste en `[0, T]` si y solo si
`b_0 > b*(T)`. La reserva mínima es un ínfimo y no se alcanza: con
`b_0 = b*(T)`, `b` toca 0. (b) En un tramo seco que empieza en 0 se tiene
`b*(L) = ∫_0^L c`, y con `c` constante, `cL`. (c) Con algo de entrada en el
tramo, el déficit neto da una cota necesaria y no suficiente:
`b*(L) ≥ max(0, ∫_0^L c − ∫_0^L i)`. La igualdad se da si y solo si
`D(s) ≤ max(0, D(L))` para todo `s ≤ L`; cuando `D(L) ≥ 0`, eso es
`∫_s^L (c − i) ≥ 0` para todo `s`: desde cualquier momento, lo que queda por
gastar no es menor que lo que queda por entrar. Por ejemplo, con `c ≡ 1` y
`L = 2`: sin entrada, `b* = 2`. Con entrada 2 en `[1, 2]`, el déficit neto es 0
pero `b* = 1`. Con la misma entrada en `[0, 1]`, `b* = 0` y basta cualquier
reserva positiva. (d) Si se ha persistido en `[0, t_1]`, la disciplina en un
tramo seco `[t_1, t_1 + L]` es posible si y solo si
`b(t_1) > ∫_{t_1}^{t_1+L} c`. Su cuenta solo usa la reserva al entrar y el gasto
del tramo.

**ML-4 (tasa frente a reserva).** (a) Con `i` y `c` constantes,
`b*(T) = (c − i)⁺·T`. Si `i < c`, la reserva dura exactamente `b_0/(c − i)`, y
persistir en `[0, T]` pide `b_0 + iT > cT`: una unidad de tasa equivale a `T`
unidades de reserva. Con `c = 1` y `T = 10`, `i = 0,5` pide una reserva de 5 e
`i = 0,6` pide 4. En un horizonte infinito se persiste si y solo si `i ≥ c`, sea
cual sea `b_0`: ninguna reserva sustituye a la tasa. (b) Cuenta el cuándo. Se
añade a la entrada `δ·g`, con `g ≥ 0` integrable, y se llama `s_1` al primer
instante en que `D` alcanza su máximo en `[0, T]`. Entonces la derivada por la
derecha de `δ ↦ b*(T)` en `δ = 0` es `−∫_0^{s_1} g`. La entrada que llega antes
de `s_1` ahorra reserva unidad por unidad en primer orden (con cantidades
finitas el máximo puede moverse y el ahorro ser menor), y la que llega después
no ahorra nada en ese horizonte, para cualquier cantidad. Con un tramo seco
`[0, 2]` a `c = 1` seguido de entrada 1,5 o 3 en `[2, 10]`, en los dos casos
`b* = 2`: ninguna tasa posterior sustituye a la reserva. (c) Con `c` constante y
la misma entrada total en `[0, T]` (media `ī`), la entrada uniforme (constante e
igual a `ī`) es la que menos reserva pide: `b*_i(T) ≥ (c − ī)⁺·T = b*_ī(T)`. La
igualdad se da si y solo si el máximo de `D_i` está en un extremo de `[0, T]`.

**ML-5 (umbral entre colapso y crecimiento).** En ML-2 (a), sean `Δ_c := c − i_c`
y `Δ_0 := i_0 − i_c`, y sea `Λ(x) := x − 1 − ln x`, que es positiva en `(0, 1)`.

- (a) Si `i_0 > i_c` e `i_0 ≥ c`, se persiste con toda reserva y `b → ∞`.
- (b) Si `i_c < i_0 < c`, se persiste si y solo si
  `b_0 > b*_∞(i_0) = (Δ_c/ρ)·Λ(Δ_0/Δ_c) = [(c − i_c)·ln((c − i_c)/(i_0 − i_c)) − (c − i_0)]/ρ`,
  y entonces `b → ∞`. Si no, el colapso llega en la primera raíz de
  `D(s) = b_0`, no más tarde de `s* = ln(Δ_c/Δ_0)/ρ`, el instante en que `i = c`
  y `b` toca su mínimo.
- (c) Si `i_0 < i_c`, se colapsa con toda reserva. La entrada se apaga en
  `t_0 = ln(i_c/(i_c − i_0))/ρ` tras un total de
  `(i_c·ln(i_c/(i_c − i_0)) − i_0)/ρ`, y desde ahí `b' = −c`.
- (d) Si `i_0 = i_c`, la entrada es constante: se persiste si y solo si
  `i_c ≥ c`.

Con `i_c < c`, el límite en el plano `(i_0, b_0)` es la curva `b_0 = b*_∞(i_0)`,
`i_c < i_0 < c`: tiene la recta `i_0 = i_c` por asíntota vertical, llega a
`b_0 = 0` en `i_0 = c`, y para `i_0 ≥ c` se persiste con toda reserva. Con
`i_c ≥ c`, el límite es la recta `i_0 = i_c`. Esa curva tiende a infinito como
`(Δ_c/ρ)·ln(1/(i_0 − i_c))` cuando `i_0 ↓ i_c`, y tiende a 0 cuando `i_0 ↑ c`. A
lo largo de ella, el cambio de reserva por unidad de entrada inicial es
`db*_∞/di_0 = −(c − i_0)/(ρ(i_0 − i_c))`: vale mucho cerca del umbral y nada al
llegar a `c`. Con `c = 1`, `i_c = 0,5` y `ρ = 0,5`:

| `i_0` | 0,51 | 0,55 | 0,6 | 0,7 | 0,8 | 0,9 | 0,99 |
|---|---|---|---|---|---|---|---|
| `b*_∞` | 2,932 | 1,403 | 0,8094 | 0,3163 | 0,1108 | 0,02314 | 0,000203 |
| `s*` | 7,824 | 4,605 | 3,219 | 1,833 | 1,022 | 0,446 | 0,040 |

Con `i_0 = 0,6`, el valor exacto es `b*_∞ = ln 5 − 4/5 ≈ 0,80944` y
`s* = 2 ln 5`.

**ML-6 (con y sin retroalimentación).** (a) *La misma entrada inicial*, en un
horizonte infinito, frente a `i ≡ i_0`:

- la retroalimentación persiste y la entrada fija colapsa si y solo si
  `i_c < i_0 < c` y `b_0 > b*_∞(i_0)`;
- la entrada fija persiste y la retroalimentación colapsa si y solo si
  `c ≤ i_0 < i_c`;
- las dos persisten si `i_0 ≥ c` e `i_0 ≥ i_c`;
- las dos colapsan en los demás casos.

Cuando las dos colapsan, con `i_0 ≤ i_c` la retroalimentación no colapsa más
tarde, y con `i_0 > i_c` no colapsa antes. Ejemplo con `c = 1`, `i_c = 0,5` y
`ρ = 0,5`: con `i_0 = 0,6` y `b_0 = 1`, la retroalimentación crece y la
entrada fija colapsa en 2,5. Con `b_0 = 0,8` colapsan las dos, en 2,9377 y en
2,0. En sentido contrario, con `i_c = 1,5`, `i_0 = 1,2` y `b_0 = 1`: con la
entrada fija, `b` crece a 0,2 por unidad de tiempo. La retroalimentada baja de
`c` en `2 ln(5/3) ≈ 1,022`, se apaga en `2 ln 5 ≈ 3,219` tras un total de
`3 ln 5 − 2,4 ≈ 2,428`, y colapsa en `3,428`.

(b) *La misma entrada media `ī` en un horizonte fijo `T`*. La retroalimentación
nunca pide menos reserva que la entrada uniforme de la misma media (ML-4 (c)).
Si la entrada sube (`i_0 > i_c`), pide estrictamente más si y solo si
`i_0 < c < i(T)`. En ese caso, las reservas con `(c − ī)⁺T < b_0 ≤ b*_∞(i_0)`
persisten en `[0, T]` con la entrada uniforme y colapsan antes de `T` con la
retroalimentación. Si la entrada baja (`i_0 ≤ i_c`), pide exactamente la misma
reserva en `[0, T]`, y la diferencia aparece después de `T`. En el ejemplo
(`i_0 = 0,6`):

- con `T = 4`, `ī = 0,8195`: la entrada uniforme pide 0,7222 y la
  retroalimentación 0,8094;
- con `T = 6`, `ī = 1,136 > c`: la uniforme pide 0 y la retroalimentación sigue
  pidiendo 0,8094;
- con `T = 1, 2, 3`, como `i(T) ≤ c`, las dos piden lo mismo: 0,3703; 0,6563;
  0,8037.

(c) *Un tramo seco antes*. Supongamos que un tramo seco declarado de duración
`L` (gasto `c`, sin entrada) deja la entrada en `i_1` y que desde ahí rige ML-2
(a). El tramo y el valor `i_1` al salir se declaran aparte: en ML-2 (a) el 0 es
absorbente, así que la vuelta a `i_1` no sale de ella; ML-2 (a) rige desde `L`.
Entonces persistir pide una reserva al entrar mayor que
`cL + b*_∞(i_1)`, con `b*_∞ := 0` si `i_1 ≥ c` e `i_1 ≥ i_c`. Si `i_1 < i_c`, o
`i_1 = i_c < c`, es imposible con cualquier reserva. Con `L = 2` e `i_1 = 0,6`
hace falta más de `2,8094`. Con `i_1 = 0,4` se colapsa incluso con una reserva
de 50.

**ML-7 (lo que el marco no decide).** (a) La liquidez depende de
`(α, P_real, c)` solo a través de `i − c`. Las dos lecturas de ML-2 (b), y
cualquier otra que dé el mismo camino de `i − c`, dan la misma `b` en todo
instante. Además, `(i + f, c + f)` deja `b` igual para toda `f` integrable con
`i + f ≥ 0` y `c + f ≥ 0`. Así, desde `b` no se separan ni la entrada del gasto
ni una lectura de la motivación de otra; para separarlas hay que observar
aparte `P_real`, `α` o `c`. (b) Si el gasto se reparte en las tres tasas del
Model H.9, la persistencia depende solo del total: mover gasto de una parte a
otra con el total fijo no cambia `b`.
(c) Ninguna de las dos reglas domina a la otra; esta frase es una lectura
(`DECLARED`) de lo que sigue, que sí está probado. En un tramo seco inicial solo
cuenta la reserva (ML-3 (b), ML-4 (b)); en un horizonte infinito con tasas
constantes solo cuenta la tasa (ML-4 (a)). El tipo de cambio entre tasa y
reserva va de 0 a ∞ según el horizonte y el momento.

## 4. Pruebas

**ML-2 (c).** `τ_r·P' = k(P − P_f) − P = (k − 1)(P − P_c)`, con
`P_c = kP_f/(k − 1)`. Como `P_c − P_f = P_f/(k − 1)` y `P_f > 0`, `P_c > P_f > 0`,
así que `i_c = αP_c > 0` y `ρ = (k − 1)/τ_r > 0`; al multiplicar por `α` sale la
ley de (a) (sympy; integrada, error 7·10⁻¹² en `[0, 5]`). Si
`P_f ≤ P_0 < P_c`, `P` baja y llega a `P_f` en un tiempo finito; por debajo,
`τ_r·P' = −P`, `P` sigue positiva y el total `∫ αP` es finito (integrado en tres
casos, con el total igual a su forma cerrada). ∎

**ML-3.** (a) De `b' = i − c` sale `b(s) = b_0 − D(s)`. `D` es continua y alcanza
su máximo en `[0, T]`, así que `b > 0` en `[0, T]` si y solo si `b_0 > D(s)` para
todo `s ≤ T`. Es la condición del Model 4.10 (D-04, punto 2) escrita con el
máximo; con `b_0 = b*(T)`, `b` se anula donde `D` alcanza el máximo. (b) Con
`i = 0`, `D(s) = ∫_0^s c` no decrece. (c) `b*(L) ≥ max(D(0), D(L))`, y la
condición de igualdad está escrita en el enunciado; además
`D(L) − D(s) = ∫_s^L (c − i)`. Los ejemplos son funciones lineales a trozos
(sympy y Fraction). (d) Es (a) tomando `t_1` como origen. ∎

**ML-4.** (a) Con tasas constantes, `D(s) = (c − i)s`. (b) Sean
`G(s) := ∫_0^s g`, que no decrece, `m := b*(T)`, `M` el conjunto donde `D = m` y
`s_1 := min M`. Para `δ > 0`, el máximo de `D − δG` es al menos
`D(s_1) − δG(s_1) = m − δG(s_1)`. Si `s_δ` es un punto de máximo de `D − δG`,
entonces `D(s_δ) ≥ m − δG(s_1)`. Por eso los puntos límite de `s_δ` cuando
`δ → 0` están en `M` y son `≥ s_1`, y, como `G` es continua y no decreciente,
`liminf G(s_δ) ≥ G(s_1)`. Entonces el máximo es como mucho
`m − δG(s_δ) = m − δ(G(s_1) + o(1))`. (Es el argumento de Danskin [Danskin
1967], rehecho.) Si `g = 0` en `[0, s_1]`, entonces `D − δG ≤ D ≤ m` y vale
`m` en `s_1`, para todo `δ ≥ 0`. (c)
`b*_i(T) ≥ max(D_i(0), D_i(T)) = max(0, (c − ī)T)`, y con la entrada uniforme
`D` es lineal y ese es su máximo. ∎

**ML-5.** Si `i_0 > i_c`, `i` crece estrictamente hacia ∞, así que
`D' = c − i` decrece: `D` es cóncava y tiende a −∞. Si además `i_0 ≥ c`,
`D' < 0` en `(0, ∞)` y `b` crece. Si `i_0 < c`, `D` crece hasta `s*`, donde
`i(s*) = c`, y luego baja, así que `b*_∞ = D(s*)`. Con
`D(s) = Δ_c s − Δ_0(e^{ρs} − 1)/ρ` se obtiene `D(s*) = (Δ_c/ρ)Λ(Δ_0/Δ_c)`
(sympy). Como `Λ(1) = 0` y `Λ'(x) = 1 − 1/x < 0` en `(0, 1)`, `Λ > 0` ahí; los
límites y la pendiente salen con sympy. Si `i_0 < i_c`, `i` decrece y llega a 0
en `t_0`; desde ahí `D(s) = cs − (total)` crece sin cota. Si `i_0 = i_c`, `i` es
constante. El límite en el plano: con `i_c < c`, `b*_∞` decrece en `(i_c, c)` y
tiende a infinito en `i_c`, así que para cada `B` hay un `η > 0` tal que todo
punto con `|i_0 − i_c| < η` y `b_0 < B` colapsa, por (b) a la derecha y por
(c), (d) en la recta y a la izquierda: la recta no es parte del límite. Con
`i_c ≥ c`, por (c) se colapsa a la izquierda de la recta, y por (d) y (a) se
persiste en ella y a la derecha. ∎

**ML-6.** (a) Sale de ML-5 y de ML-4 (a) en un horizonte infinito. Para el orden
de los colapsos: con `i_0 ≤ i_c`, `i ≤ i_0` y `D ≥ D_fija`; con `i_0 > i_c`, al
revés. (b) La desigualdad es ML-4 (c). Si `i` crece, `D` es cóncava. Si
`D'(0) = c − i_0 ≤ 0`, el máximo es 0, y también lo es `(c − ī)⁺T`, porque
`ī ≥ i_0 ≥ c`. Si `D'(T) = c − i(T) ≥ 0`, el máximo es `D(T) = (c − ī)T`. Si no,
`D'(0) > 0 > D'(T)`, el máximo es interior, igual a `D(s*)` y estrictamente
mayor que en los extremos. Si `i` decrece, `D` es convexa y su máximo está en un
extremo. (c) Es ML-3 (d), seguido de ML-5 desde `i_1` con la reserva
`b(t_1) − cL`. ∎

**ML-7.** (a) `b(t) = b_0 + ∫_0^t (i − c)`. Las dos lecturas de ML-2 (b) dan la
misma `i` (sympy; integradas, diferencia 7·10⁻¹³). (b) La suma de las tres tasas
es `c`, y mover una cantidad de una a otra no la cambia (es la identidad del
Model H.9). (c) Es ML-3 (b) más ML-4 (a), (b); que ninguna regla domine es la
lectura de esos dos hechos. ∎

## 5. Comprobaciones

Por máquina el 2026-10-14, una vez, con tres guiones (uno de sympy, uno de
integración y aritmética exacta y uno de mpmath) y dos más tras la lectura (el
cuarto y el quinto), con sus salidas, no publicados, fuera del repositorio;
todo de acuerdo.
Sympy (37): la solución de `b` y la de la ley de ML-2; la reducción y las dos
lecturas de ML-2 (b), (c); los ejemplos de ML-3 (c) y ML-4 (a); en ML-5, la
forma cerrada de `D`, su concavidad, `s*`, `D(s*) = (Δ_c/ρ)Λ(Δ_0/Δ_c)`, la
pendiente, los dos límites, `t_0` y el total bajo el umbral, y el ejemplo
`ln 5 − 4/5`; los números de ML-6; ML-7 (a), (b). Integración (scipy DOP853 a
10⁻¹², 244 integraciones, independiente de las formas cerradas; 124 de los 345
casos del reparto de ML-5, los de `i_0 > i_c` e `i_0 ≥ c`, se deciden por el
argumento de ML-5 (a), sin integrar) y aritmética exacta (Fraction), en
el guion de integración (23): el reparto de ML-5 en una rejilla de 225 puntos `(i_0, b_0)`
y en 120 ternas `(c, i_c, ρ)` al azar, sin un desacuerdo; para siete valores de
`i_0`,
`b*_∞ ± 10⁻⁶` crece y colapsa (mínimo de `b` = 1,00·10⁻⁶ por encima); los
tiempos de colapso de ML-6 (a) (2,937659, contrastado con la raíz por mpmath;
3,428314); ML-6 (c) con `2,8094 ± 10⁻⁶` y con reserva 50; ML-2 (c) integrada;
las dos lecturas de ML-7 (a); ML-4 (c) en 2000 entradas a trozos al azar (la
desigualdad y su caso de igualdad; 585 estrictos); ML-4 (b) en 1000 casos al
azar, con la derivada exacta; los ejemplos de ML-3 (c) y ML-4 (b). Mpmath a 30
dígitos, en el guion de mpmath (11): ML-6 (b) con entrada que sube (`T` = 1, 2,
3, 4, 6, 8: estricta solo si `i(T) > c`) y que baja (`T` = 1, 2, 3, 4 y 6, con
`i_0 = 1,2 > c`: diferencia `< 10⁻¹⁵`). Tras la lectura, en el cuarto guion (38;
sympy, scipy LSODA con el mínimo de `b` leído donde `i = c`, y Fraction): el
límite de ML-5 en el plano (con `c = 1`, `i_c = 0,5`, `ρ = 0,5` y
`b_0` = 0,5; 3; 10, una caja de 35 puntos alrededor de `(i_c, b_0)` colapsa
entera y la curva se cruza donde dice; otros 300 puntos en 20 ternas al azar con
`i_c < c`; con `i_c` = 1,3 y 1, la recta separa en 20 casos; con `i_0 ≥ c` y
reserva 10⁻⁶ se persiste); en ML-2 (c), `P_c − P_f = P_f/(k − 1)`, los
contraejemplos `P_f` = 0 y −0,2 (`P_c ≤ P_f`, `i_c ≤ 0`) y el régimen por
debajo de `P_f` integrado en tres casos (`P` sigue positiva, el total coincide
con su forma cerrada y se colapsa con reservas 50 y 500); en la segunda lectura
de ML-2 (b), `α` llega a 0 en `t_0 = 1,832581` (`α_0 = 0,6`, `α_c = 1`,
`ρ = 0,5`) e `i = αP̄` es la de ML-2 (a); las fórmulas de ML-5 con `Δ_c`, `Δ_0`;
ML-4 (b) en primer orden (un ejemplo con dos picos: ahorro `0,4δ` exacto hasta
`δ = 1/4`, y 0,1 para `δ` = 1/2, 1 y 5) y, con la entrada después de `s_1`,
ningún ahorro para cualquier cantidad (500 casos exactos al azar); el ejemplo de
ML-6 (a). En el quinto, el recuento de integraciones del guion de integración.
Localizadores: el capítulo IV de Asmussen–Albrecher se cotejó el 2026-10-14 con
el orden de capítulos que dan los catálogos de bibliotecas, no con el libro;
Danskin 1967 va sin localizador (la prueba de ML-4 (b) está rehecha entera).

## 6. Relación con GTPA v2.2.1

Solo ML-3 (a) está ya en la edición: es la condición de persistencia del Model
4.10 (D-04, punto 2), escrita con el máximo; ML-7 (b) aplica la identidad de
reparto del Model H.9. Lo demás (el tramo seco, la tasa frente a la reserva, la
entrada con retroalimentación y su umbral, la comparación con y sin ella) es
nuevo y no está en ninguna edición.

## 7. Lo que no dice

- Nada sobre personas. «Motivación», «disciplina», «liquidez», «reserva»,
  «entrada» y «gasto» nombran reglas y números de un presupuesto declarado. La
  nota no dice que nadie tenga una reserva, una entrada o un gasto, ni cuáles.
  La Definición H.2 dice que la evidencia de M1–M7 como descripción de
  cualquier persona es cero; tampoco hay ninguna de que alguna persona cumpla
  estos modelos, y esta nota no añade ninguna.
- No es física. El presupuesto es una cantidad declarada, no energía ni
  metabolismo (Definición 1.5; «energía» y «metabólico» son nombres de costes
  declarados, Definición H.2, M5, y Definición 2.9). Del Model H.9 solo se toma
  la suma: ni su conservación estricta ni su lectura como organismo.
- No es psicología. No dice qué son la motivación ni la disciplina: da dos
  reglas declaradas con esos nombres y lo que se sigue de ellas. Otras lecturas
  (la motivación como regla de gasto, la disciplina como un coste añadido)
  serían otros modelos.
- El marco no decide qué lectura de la motivación es la buena (ML-7 (a)) ni
  cuál de las dos reglas es mejor (ML-7 (c)). Los valores de `c`, `i_c`, `ρ` y
  `α` no salen de ningún dato: se declaran. Fuera de su modelo declarado,
  ningún resultado vale. No es claim ni texto de ninguna edición.

## 8. Lo que queda abierto

- `OPEN`. Una entrada con ruido (llegadas al azar, o `i` con ruido) y la
  probabilidad de colapso. La teoría clásica de la ruina [Asmussen–Albrecher
  2010, cap. IV] da fórmulas en modelos declarados; aquí no se han hecho.
- `OPEN`. Una retroalimentación con techo (saturada). El umbral `i_c` sigue
  siendo el equilibrio inestable, pero la reserva mínima pierde la forma
  cerrada.
- `OPEN`. Una entrada alimentada por una de las partes del gasto (Model H.9).
  Entonces sostener el gasto en un tramo seco cuesta reserva y protege la
  entrada futura, y recortarlo hace lo contrario. Elegir el gasto pasa a ser un
  problema de control con la restricción de ML-3.
- `OPEN`. Un tramo seco de duración desconocida (`L` al azar), y la reserva que
  asegura persistir con una probabilidad dada.

## Fuentes y referencias

Leído en `b52bf66`, solo lectura: el Model 4.10, el Model H.9, D-04 (CROSSWALK),
las Definiciones 1.5, 2.9, 3.1 y H.2, el Result 3.4 y, de UFD v2.0, U-01.

- J. M. Danskin, *The Theory of Max-Min and its Application to Weapons
  Allocation Problems*, Springer, 1967 — el teorema de la derivada direccional
  de un máximo (sin localizador).
- S. Asmussen, H. Albrecher, *Ruin Probabilities*, 2.ª ed., World Scientific,
  2010 — cap. IV (el modelo de Poisson compuesto, de Cramér y Lundberg).
