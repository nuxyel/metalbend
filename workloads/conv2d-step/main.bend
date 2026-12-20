# conv2d-step: one bias-free 3x3 convolution from BendTorch (Conv2dNB: 8 images of 16 x 16 with 8 channels in, 16
# out, padding 1, stride 1), trained with AdamW under MSE for 100 steps. What it measures is the patch gather (im2col)
# and its gradient (col2im), the products around them, and the training step's machinery around a layer. Each loss's
# bits printed, then one hash of the final weights and both AdamW moments.
#
# The inputs, targets and starting weights come from the same hash of each number's index as rmsnorm-step's (BendTorch's
# demo/smol_block.bend's gen), so no files are read. Images are rows of channels, (image, y, x) by channel, as
# BendTorch's Conv2d takes them.

import Base
import bendtorch@2.1.0.0/main.bend as T
import bend-ml-tensor-array@0.1.20.0/main.bend as TA
import ../../lib/mb.bend as MB

# log2 of the most parallel blocks of each product, as in the block workloads
def PAR() -> Nat:
  8n

# 8 images, 8 channels in, 16 out, a 3 x 3 kernel, padding 1: the image side is k + hs - 2p = 16 with hs = 15
def NI() -> Nat:
  8n

def CI() -> Nat:
  8n

def CO() -> Nat:
  16n

def HS() -> Nat:
  15n

# rows: n images of 16 x 16 positions, in and out
def RX() -> Nat:
  Nat.mul(NI(), T.chw(3n, HS(), HS(), 1n))

def RY() -> Nat:
  Nat.mul(NI(), T.cohw(3n, HS(), HS(), 1n, 0n))

def K() -> Nat:
  T.ckk(CI(), 3n)

def P() -> Type:
  TA.Mat<CO(), K()>

def X() -> Type:
  TA.Mat<RX(), CI()>

def Y() -> Type:
  TA.Mat<RY(), CO()>

def S() -> Type:
  TA.Mat<RY(), K()>

def Conv() -> T.Layer<P, X, Y, S>:
  T.Conv2dNB(NI(), CI(), CO(), 3n, HS(), HS(), 1n, 0n, PAR())

def mse(y: Y, t: Y) -> T.LossOut<Y>:
  T.MSE(RY(), CO(), y, t)

# ---- numbers from a hash of their index: (h mod 65536 - 32768) · scale, exact in F32 (rmsnorm-step's gen) ----

def hsh(+i: U32, +s: U32) -> U32:
  +x0 = ((i * 2654435761 : U32) + (s * 40503 : U32) : U32)
  +x1 = U32.xor(x0, U32.div(x0, 32768))
  +x2 = (x1 * 2246822519 : U32)
  U32.xor(x2, U32.div(x2, 8192))

def val(+i: U32, +s: U32, +sc: F32) -> F32:
  ((U32.to_f32(U32.mod(hsh(i, s), 65536)) - 32768.0 : F32) * sc : F32)

def gen_l(k: Nat, +i: U32, +s: U32, +sc: F32, a: Array<F32>) -> Array<F32>:
  match k:
    case 0n:
      Array.set(F32, a, i, val(i, s, sc))
    case 1n+q:
      gen_l(q, (i + 1 : U32), s, sc, Array.set(F32, a, i, val(i, s, sc)))

def gen(+r: Nat, +c: Nat, +s: U32, +sc: F32) -> TA.Mat<r, c>:
  TA.Mat{gen_l(Nat.sub(Nat.mul(r, c), 1n), 0, s, sc, T.zeros_a(Nat.mul(r, c)))}

# weights in about ±1/64 (scale 2^-21) times 16, about ±1/4 over 72 inputs; inputs and targets in about ±1 (2^-15)
def params() -> P:
  gen(CO(), K(), 7, 0.00000762939453125)

def input(+step: U32) -> X:
  gen(RX(), CI(), (1000 + step : U32), 0.000030517578125)

def target(+step: U32) -> Y:
  gen(RY(), CO(), (2000 + step : U32), 0.000030517578125)

# ---- training ----

def cfg() -> T.OptCfg:
  T.CAdamW{0.001, 0.9, 0.999, 0.00000001, 0.01, 0.1, 0.001}

def then(tr: T.Train<P>, k: @+l: F32 -> T.Train<P> -> IO(T.Train<P>)) -> IO(T.Train<P>):
  match tr:
    case T.Train{p, g, st, c, p1, p2, +l}:
      k(l, T.Train{p, g, st, c, p1, p2, l})

# k steps from input `step`, printing each step's loss
def tloop(k: Nat, +step: U32, tr: T.Train<P>) -> IO(T.Train<P>):
  match k:
    case 0n:
      IO.pure(T.Train<P>, tr)
    case 1n+q:
      then(T.Train.step(~P, ~X, ~Y, ~S, ~Y, ~Conv(), ~mse, tr, input(step), target(step)), +l => tr2 => IO.bind(Unit, T.Train<P>, T.F32.print("loss", l), u => tloop(q, (step + 1 : U32), tr2)))

# ---- the final state: the weights and both AdamW moments, hashed as one array by lib/mb.bend's hash ----

def NP() -> U32:
  T.Layer.count(P, X, Y, S, Conv())

def flat_v(r: T.PA<P>) -> Array<F32>:
  match r:
    case T.PA{p, xs, off}: xs

def flat_m(v: P, r: T.PA<P>) -> Array<F32>:
  match r:
    case T.PA{p, xs, off}: flat_v(T.Layer.store(P, X, Y, S, Conv(), v, xs, off))

def flat_w(m: P, v: P, r: T.PA<P>) -> Array<F32>:
  match r:
    case T.PA{p, xs, off}: flat_m(v, T.Layer.store(P, X, Y, S, Conv(), m, xs, off))

def NS() -> Nat:
  U32.to_nat((3 * NP() : U32))

def flat(p: P, m: P, v: P) -> Array<F32>:
  flat_w(m, v, T.Layer.store(P, X, Y, S, Conv(), p, T.zeros_a(NS()), 0))

def show_state(tr: T.Train<P>) -> IO(Unit):
  match tr:
    case T.Train{p, g, T.TwoMom{m, v}, c, p1, p2, l}:
      MB.show_hash(MB.hash(NS(), flat(p, m, v)))
    case T.Train{p, g, st, c, p1, p2, l}:
      IO.print("no moments")

def main() -> IO(Unit):
  do IO<Unit>:
    T.OptCfg.check(cfg())
    tr : T.Train<P> <- tloop(100n, 0, T.Train.new(~P, ~X, ~Y, ~S, ~Conv(), cfg(), params()))
    show_state(tr)
    IO.print("done")
