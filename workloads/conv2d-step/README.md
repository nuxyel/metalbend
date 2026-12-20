# conv2d-step

One bias-free 3 x 3 convolution from BendTorch (`Conv2dNB`: 8 images of 16 x 16, 8 channels in, 16 out, padding 1,
stride 1), trained with AdamW under MSE for 100 steps. What it measures is the patch gather (im2col), its gradient
(col2im), the three products around them (the forward, the input's gradient and the weight's) and the training step
around a layer.

## Where it comes from

BendTorch's `Conv2dNB` and `MSE` from `bendtorch@2.1.0.0` (with `bend-ml-tensor-array@0.1.20.0`), the inputs and the
training loop as in `rmsnorm-step`. The images are rows of channels, (image, y, x) by channel, as the layer takes them;
the starting weights come from the same hash of their index as the inputs, at scale 2^-17.

## The C target

`native.c`, with `lib/bt.h`: the gather (columns by channel, then ky, then kx, a cell outside the image 0), the product
`y = patches · Wᵀ`, the loss, `dpatches = dy · W` (precise), `dW += dyᵀ · patches`, the scatter of `dpatches` back to
the image (computed and dropped, as the layer computes it), and the step, for 100 steps, in the layer's order of
operations.

## The oracle

It prints each loss's bits, then one hash of the final weights and both AdamW moments: `9e468e0a5a053a78`, on 1 and 16
threads and in C.

## The mutants (`scripts/mutate.py`)

- one step fewer: caught;
- padding 0 in place of 1: caught (the image's size no longer matches, so it does not check);
- C: the gather reads the kernel's columns flipped: caught;
- C: the weight gradient reads the target in place of the loss's gradient: caught;
- C: the scatter back to the image skips its last row: survives, by design. The input's gradient of a first layer is
  dropped, by the layer as by the C target, and nothing hashes it. The workload times that scatter; it does not check it.
