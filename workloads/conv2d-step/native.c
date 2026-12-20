// conv2d-step's target: BendTorch's Conv2dNB (8 images of 16 x 16, 8 channels in, 16 out, a 3 x 3 kernel, padding 1,
// stride 1) trained with AdamW under MSE for 100 steps on the same inputs and targets, in bendtorch@2.1.0.0's order of
// operations: the patch gather (im2col: rows (image, y, x), columns (channel, ky, kx), a cell outside the image 0), the
// product y = patches · Wᵀ, the loss, dpatches = dy · W (precise), dW += dyᵀ · patches, the gradient's scatter back to
// the image (col2im, computed and dropped, as the layer computes it), the step. Each loss's bits printed, then the hash
// of the final weights and moments (bt_show_state). Bend's flags: clang -std=c11 -O3.
#include "../../lib/bt.h"

enum { NI = 8, H = 16, W = 16, C = 8, CO = 16, KS = 3, PAD = 1, STEPS = 100 };
enum { N = NI * H * W, K = C * KS * KS };

static void im2col(const float *x, float *pt) {
  for (int b = 0; b < NI; b++)
    for (int oy = 0; oy < H; oy++)
      for (int ox = 0; ox < W; ox++) {
        float *row = pt + (size_t)((b * H + oy) * W + ox) * K;
        for (int i = 0; i < K; i++) {
          int ch = i / (KS * KS), ky = (i % (KS * KS)) / KS, kx = i % KS;
          int iy = oy + ky - PAD, ix = ox + kx - PAD;
          row[i] = (iy >= 0 && iy < H && ix >= 0 && ix < W) ? x[((size_t)(b * H + iy) * W + ix) * C + ch] : 0.0f;
        }
      }
}

// every patch cell that read an image cell adds into it, in raster order of the patches and then of the cells
static void col2im(const float *dp, float *dx) {
  for (size_t j = 0; j < (size_t)N * C; j++) dx[j] = 0.0f;
  for (int pos = 0; pos < N; pos++) {
    int b = pos / (H * W), r = pos % (H * W), oy = r / W, ox = r % W;
    for (int i = 0; i < K; i++) {
      int ch = i / (KS * KS), ky = (i % (KS * KS)) / KS, kx = i % KS;
      int iy = oy + ky - PAD, ix = ox + kx - PAD;
      if (iy >= 0 && iy < H && ix >= 0 && ix < W) {
        size_t s = ((size_t)(b * H + iy) * W + ix) * C + ch;
        dx[s] = dx[s] + dp[(size_t)pos * K + i];
      }
    }
  }
}

int main(void) {
  bt_param w = bt_param_new(CO * K);
  bt_gen(w.w, CO * K, 7, 0.00000762939453125f);
  float *x = mb_zeros(N * C), *t = mb_zeros(N * CO), *pt = mb_zeros((size_t)N * K), *y = mb_zeros(N * CO);
  float *q = mb_zeros(N * CO), *dp = mb_zeros((size_t)N * K), *dx = mb_zeros(N * C);
  bt_train tr = {0.0f, 0.0f};
  for (uint32_t s = 0; s < STEPS; s++) {
    bt_gen(x, N * C, 1000 + s, BT_X_SCALE);
    bt_gen(t, N * CO, 2000 + s, BT_X_SCALE);
    im2col(x, pt);
    bt_lin_fwd(N, K, CO, w.w, pt, y);
    float l = bt_mse(N * CO, y, t, q);
    bt_lin_bwd(N, K, CO, w.w, pt, y, dp, w.g);
    col2im(dp, dx);
    bt_opt o = bt_opt_next(&tr);
    bt_adam(&o, CO * K, w.w, w.g, w.m, w.v);
    printf("loss %u\n", f2u(l));
  }
  bt_param *ps[] = {&w};
  bt_show_state(ps, 1);
  printf("done\n");
  return 0;
}
