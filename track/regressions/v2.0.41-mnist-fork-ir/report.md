# mnist-fork: instructions, v2.0.40 to v2.0.41

`git bisect` over bendlang/bend from v2.0.40 ([`624dd9f4607c`](https://github.com/bendlang/bend/commit/624dd9f4607cd29b0871a9b96d413bfb11e92f52)) to v2.0.41 ([`4196f030447a`](https://github.com/bendlang/bend/commit/4196f030447ad669a56a6fefa061203d8d0c1d5b)), 74 commits, each step a source build of Bend and one Cachegrind count of the workload (`scripts/bisect.sh`; clang 18.1.3, valgrind 3.22.0). A commit is bad when its instructions are nearer the bad end's than the good end's; one that does not build or whose output is not its oracle is skipped.

**First bad commit:** [`d60b4c68403e`](https://github.com/bendlang/bend/commit/d60b4c68403efa090177b9fc7fbb18fd8ebd410d) fix(runtime): a device lane that misses the heap stops at its next step (#1924) (#2087)
**Pull request:** [bendlang/bend#2087](https://github.com/bendlang/bend/pull/2087) fix(runtime): a device lane that misses the heap stops at its next step (#1924)
**Change:** instructions +50.85% at that commit (from its parent [`737cd8e89530`](https://github.com/bendlang/bend/commit/737cd8e89530ea9f9376957c8f5d08f57f6ce367)), +50.85% over the whole range.

| | commit | instructions | D1 misses | output |
|---|---|---:|---:|---|
| good end | `624dd9f4607c` | 11,811,254,474 | 311,432,826 | its oracle |
| parent | `737cd8e89530` | 11,811,254,474 | 311,432,826 | its oracle |
| first bad | `d60b4c68403e` | 17,816,857,474 | 311,431,226 | its oracle |
| bad end | `4196f030447a` | 17,816,848,727 | 311,434,424 | its oracle |

## Steps

| # | commit | instructions | D1 misses | verdict | why |
|---:|---|---:|---:|---|---|
| 1 | `38103b3d4642` fix(comp): a rejected recursive instance keys apart from a type named  | 17,816,857,799 | 311,431,226 | bad | instructions +50.85% from the good end (+50.85% at the bad end) |
| 2 | `453770473aac` fix(demos): app_slash_boss_3d's laws keep a frame with no Esc and no C | 17,816,857,474 | 311,431,226 | bad | instructions +50.85% from the good end (+50.85% at the bad end) |
| 3 | `ca77ef289bf6` perf(js): char_len reads the code point once (#2085) | 11,811,254,474 | 311,432,826 | good | instructions +0.00% from the good end (+50.85% at the bad end) |
| 4 | `a9ff15619f66` fix(io): a JS TCP.recv's max is a cap, not its buffer size (#2084) | 11,811,254,474 | 311,432,826 | good | instructions +0.00% from the good end (+50.85% at the bad end) |
| 5 | `d60b4c68403e` fix(runtime): a device lane that misses the heap stops at its next ste | 17,816,857,474 | 311,431,226 | bad | instructions +50.85% from the good end (+50.85% at the bad end) |
| 6 | `737cd8e89530` test(io): every test file gets a fresh /tmp name, and a gate's shard i | 11,811,254,474 | 311,432,826 | good | instructions +0.00% from the good end (+50.85% at the bad end) |

## Per function, parent to first bad commit (Cachegrind, instructions)

The functions that changed, largest first; together +6,005,603,000. A function carrying at least 5% of that is marked.

| function | parent | commit | change | share | |
|---|---:|---:|---:|---:|---|
| `WL_FID_0x236efa65086abc5955a9e74563e24668_main_cpar` | 4,615,974,000 | 10,621,577,000 | +6,005,603,000 | 100.0% | moved |

All of them: `functions.tsv`.

## The emitted C, parent to first bad commit

Definitions whose text differs (lines added, removed): `(top-level)` (+12 -9), `spin_0x236efa65086abc5955a9e74563e24668_main_cbrows` (+0 -1), `spin_0x236efa65086abc5955a9e74563e24668_main_depth` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_depth_go` (+0 -1), `spin_0x236efa65086abc5955a9e74563e24668_main_join2` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_pk_b2` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_pk_d` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_pk_leaf` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_pk_of` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_rblock` (+1 -2), `spin_0x236efa65086abc5955a9e74563e24668_main_tg_c` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_Mat_add_row` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_Mat_relu` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_Mat_relu_bwd` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_Mat_sgd` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_Mat_softmax_ce` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_add_row2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_addl` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_bias_rows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cap_pick` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cap_step` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cb_row` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cb_rows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cb_write` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_ce_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_exp` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_grad` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_max` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_p` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_p2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_row0` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_row1` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_row2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_row3` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cea_rows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_colsum_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cwr` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_cwr_add` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_dotg` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_dotr` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_fst_nat` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_gcols` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_gemm` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_gemm_ac` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_grows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_hit` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_leb` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_mask_l` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_mmul_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_mmul_nt_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_mmul_tn_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_mpair_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pick0` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g0` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g1` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g3` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g4` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g5` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g6` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_g7` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_line` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_lines` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pkt_leaf` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pos` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pos2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_read_l` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_relu_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_relu_l` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_sgd_l` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_split_depth` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_split_pick` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_cell` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_cols` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_comb` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_dot` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_fin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_g` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_lcols` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_lfin` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_lrows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_out_seq` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_pk2` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_rows` (+0 -1), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_t8_set` (+1 -2), `spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_write_la` (+0 -1), `spin_Array_fork` (+1 -2), `spin_Array_join` (+1 -2), `spin_Bool_and` (+1 -2), `spin_Bool_pick` (+1 -2), `spin_Cmp_is_eq` (+1 -2), `spin_Cmp_is_le` (+1 -2), `spin_F32_max` (+1 -2), `spin_List_reverse` (+1 -2), `spin_List_reverse_go` (+0 -1), `spin_Nat_div` (+1 -2), `spin_Nat_is_eq` (+1 -2), `spin_Nat_is_le` (+1 -2), `spin_Nat_mod` (+1 -2), `spin_Pair_fst` (+1 -2), `spin_Pair_snd` (+1 -2), `spin_______lib_mb_f2u` (+1 -2), `spin_______lib_mb_hash` (+1 -2), `spin_______lib_mb_hash_go` (+0 -1), `spin_______lib_mb_rand` (+1 -2), `spin_______lib_mb_rand_go` (+0 -1), `spin_______lib_mb_rand_s` (+1 -2), `spin_______lib_mb_rand_s_go` (+0 -1), `spin_______lib_mb_u2f` (+1 -2), `spin_______lib_mb_val` (+1 -2), `spin_______lib_ta18_rmat2` (+1 -2), `spin_label` (+1 -2), `spin_labels_go` (+0 -1), `spin_s13` (+1 -2), `spin_u1` (+1 -2), `spin_u2` (+1 -2), `spin_u3` (+1 -2), `spin_u4` (+1 -2), `spin_wmat2` (+1 -2), `term_drop` (+1 -1), `work_loop` (+0 -1).

```diff
--- parent/(top-level)
+++ commit/(top-level)
@@ -125,5 +125,5 @@
 #define WL_DYN(F)  __attribute__((musttail)) return wl_tab[F](WL_ALL)
 #endif
-#define WL_SPIN     for (;;) { if (err_spun(e.mem, &wpoll)) { return 0; }
+#define WL_SPIN     for (u32 wpoll = 0;;) { if (err_spun(e, &wpoll)) { return 0; }
 #define WL_SPUN     } break;
 #define WL_AGAIN(F) continue
@@ -178,4 +178,7 @@
   DEV u64* mem;
   DEV u64* alc;
+#if DEVICE
+  THR u32* stop;
+#endif
 } Env;
 
@@ -309,5 +312,5 @@
 #define f32_show(e, x) (err_post(e.mem, ERR_FIDS), 0)
 #define f32_read(e, s) (err_post(e.mem, ERR_FIDS), 0)
-#define corpus_grow(H, n) false
+#define corpus_grow(H, n) (*e.stop = 1, false)
 
 #endif
@@ -604,4 +607,6 @@
 
 
+#define err_spun(e, n) (*e.stop || (++*n & 4095) == 0 && err_seen(e.mem))
+
 #else
 
@@ -622,4 +627,6 @@
 
 
+#define err_spun(e, n) 0
+
 // Flush if free, report the fault, then re-raise its signal.
 
@@ -627,5 +634,4 @@
 
 #define err_seen(H)    (DEVICE && a32_load(a32_at(H, H_ERROR_CODE)) != 0)
-#define err_spun(H, n) ((++*(n) & 4095) == 0 && err_seen(H))
 
 #if __METAL_VERSION__ >= 320
@@ -1444,8 +1450,7 @@
   }
   a32_store(get, *get + 1);
-  u32 spin = 0;
   for (;;) {
     Term r = work_loop(e, stk, t, seq);
-    if (r == 0) {
+    if (r == 0 || err_seen(H)) {
       return 2;
     }
@@ -1453,7 +1458,4 @@
       bool nofk = fid_nofk(term_aux(r));
       Term k    = H[task_tail(r)];
-      if (err_spun(H, &spin)) {
-        return 2;
-      }
       if (stride != 0 && nofk && (DEVICE || k == TERM_HOLE
         || !fid_resw(term_aux(k)) || fid_nofk(term_aux(k)))) {
@@ -1511,5 +1513,6 @@
   u32 me     = row * CUBE_T + stride * lane;
   u32 rg     = pass == 1 ? ring_flip(me) : me;
-  Env e      = { H, H + ALC_OFF + me };
+  u32 stop   = 0;
+  Env e      = { H, H + ALC_OFF + me, &stop };
   DEV Term* stk = (DEV Term*)(H + STAK_OFF + me);
   if (lane == 0) {
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_cbrows
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_cbrows
@@ -1,4 +1,3 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_cbrows(Env e, THR Term* o, u32 r0, Term r1, Term r2, Term r3, u32 r4, Term r5, u32 r6, u32 r7, u32 r8, Term r9, u64 q9, Term r10, u64 q10, Term r11, u64 q11) {
-  u32 wpoll = 0;
   Term h9 = r9;
   Term h10 = r10;
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_depth
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_depth
@@ -1,6 +1,5 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_depth(Env e, THR Term* o, Term r0) {
-  u32 wpoll = 0;
   Term _n_0 = r0;
-  WL_SPIN
+  for (;;) {
     Term _a_0 = ((u64)(u32)(_n_0));
     Term _o_0[1];
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_depth_go
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_depth_go
@@ -1,4 +1,3 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_depth_go(Env e, THR Term* o, Term r0, u32 r1, u32 r2, u32 r3, Term r4) {
-  u32 wpoll = 0;
   Term _f_0 = r0;
   u32 _ok_0 = r1;
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_join2
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_join2
@@ -1,4 +1,3 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_join2(Env e, THR Term* o, Term r0, u64 q0, Term r1, u64 q1, Term r2, u64 q2, Term r3, u64 q3) {
-  u32 wpoll = 0;
   Term h0 = r0;
   Term h1 = r1;
@@ -9,5 +8,5 @@
   Term _r_0 = r2;
   Term _r_1 = r3;
-  WL_SPIN
+  for (;;) {
     Term _o_0[1];
     if (spin_Array_join(e, _o_0, _l_0, _l_0 == h0 ? q0 : blk_loc(e.mem, _l_0), _r_0, _r_0 == h2 ? q2 : blk_loc(e.mem, _r_0)) == 0) {
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_pk_b2
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_pk_b2
@@ -1,9 +1,8 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_pk_b2(Env e, THR Term* o, Term r0, u64 q0, Term r1, u64 q1) {
-  u32 wpoll = 0;
   Term h0 = r0;
   Term h1 = r1;
   Term _r_0 = r0;
   Term _r_1 = r1;
-  WL_SPIN
+  for (;;) {
     o[0] = _r_0;
     o[1] = _r_1;
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_pk_d
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_pk_d
@@ -1,7 +1,6 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_pk_d(Env e, THR Term* o, u32 r0, Term r1) {
-  u32 wpoll = 0;
   u32 _big_0 = r0;
   Term _d_0 = r1;
-  WL_SPIN
+  for (;;) {
     if (_big_0 == 1) {
       o[0] = _d_0;
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_pk_leaf
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_pk_leaf
@@ -1,4 +1,3 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_pk_leaf(Env e, THR Term* o, Term r0, u32 r1, u32 r2, u32 r3, u32 r4, u32 r5, Term r6, Term r7, u64 q7, Term r8, u64 q8) {
-  u32 wpoll = 0;
   Term h7 = r7;
   Term h8 = r8;
@@ -12,5 +11,5 @@
   Term _r_0 = r7;
   Term _r_1 = r8;
-  WL_SPIN
+  for (;;) {
     Term _o_0[2];
     if (spin_0xf4dfe0b415f12cd7b6b3e20aa7cc5aa0_main_pk_lines(e, _o_0, _cnt_0, _e_0, _e_1, _e_2, _i0_0, _i0_0, _e_3, _e_4, _r_0, _r_0 == h7 ? q7 : blk_loc(e.mem, _r_0), _r_1, _r_1 == h8 ? q8 : blk_loc(e.mem, _r_1)) == 0) {
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_pk_of
+++ commit/spin_0x236efa65086abc5955a9e74563e24668_main_pk_of
@@ -1,9 +1,8 @@
 INLINE Term spin_0x236efa65086abc5955a9e74563e24668_main_pk_of(Env e, THR Term* o, Term r0, u64 q0, Term r1, u64 q1) {
-  u32 wpoll = 0;
   Term h0 = r0;
   Term h1 = r1;
   Term _r_0 = r0;
   Term _r_1 = r1;
-  WL_SPIN
+  for (;;) {
     o[0] = _r_0;
     o[1] = _r_1;
--- parent/spin_0x236efa65086abc5955a9e74563e24668_main_rblock
```
1259 more lines in `c.diff`, the whole file's diff.

## Again

From a clone of this repository (bun, clang and valgrind on PATH):

```sh
make data
scripts/count.sh 737cd8e89530 mnist-fork
scripts/count.sh d60b4c68403e mnist-fork
scripts/bisect.sh mnist-fork v2.0.40 v2.0.41 ir
```

The run: https://github.com/nuxyel/metalbend/actions/runs/48680766357.
