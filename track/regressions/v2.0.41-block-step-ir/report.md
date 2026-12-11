# block-step: instructions, v2.0.40 to v2.0.41

`git bisect` over bendlang/bend from v2.0.40 ([`624dd9f4607c`](https://github.com/bendlang/bend/commit/624dd9f4607cd29b0871a9b96d413bfb11e92f52)) to v2.0.41 ([`4196f030447a`](https://github.com/bendlang/bend/commit/4196f030447ad669a56a6fefa061203d8d0c1d5b)), 74 commits, each step a source build of Bend and one Cachegrind count of the workload (`scripts/bisect.sh`; clang 18.1.3, valgrind 3.22.0). A commit is bad when its instructions are nearer the bad end's than the good end's; one that does not build or whose output is not its oracle is skipped.

**First bad commit:** [`d60b4c68403e`](https://github.com/bendlang/bend/commit/d60b4c68403efa090177b9fc7fbb18fd8ebd410d) fix(runtime): a device lane that misses the heap stops at its next step (#1924) (#2087)
**Pull request:** [bendlang/bend#2087](https://github.com/bendlang/bend/pull/2087) fix(runtime): a device lane that misses the heap stops at its next step (#1924)
**Change:** instructions +83.37% at that commit (from its parent [`737cd8e89530`](https://github.com/bendlang/bend/commit/737cd8e89530ea9f9376957c8f5d08f57f6ce367)), +83.37% over the whole range.

| | commit | instructions | D1 misses | output |
|---|---|---:|---:|---|
| good end | `624dd9f4607c` | 29,241,369,011 | 379,029,258 | its oracle |
| parent | `737cd8e89530` | 29,241,369,011 | 379,029,258 | its oracle |
| first bad | `d60b4c68403e` | 53,621,235,456 | 379,029,266 | its oracle |
| bad end | `4196f030447a` | 53,620,979,704 | 379,044,629 | its oracle |

## Steps

| # | commit | instructions | D1 misses | verdict | why |
|---:|---|---:|---:|---|---|
| 1 | `38103b3d4642` fix(comp): a rejected recursive instance keys apart from a type named  | 53,621,235,744 | 379,029,266 | bad | instructions +83.37% from the good end (+83.37% at the bad end) |
| 2 | `453770473aac` fix(demos): app_slash_boss_3d's laws keep a frame with no Esc and no C | 53,621,235,456 | 379,029,266 | bad | instructions +83.37% from the good end (+83.37% at the bad end) |
| 3 | `ca77ef289bf6` perf(js): char_len reads the code point once (#2085) | 29,241,369,011 | 379,029,258 | good | instructions +0.00% from the good end (+83.37% at the bad end) |
| 4 | `a9ff15619f66` fix(io): a JS TCP.recv's max is a cap, not its buffer size (#2084) | 29,241,369,011 | 379,029,258 | good | instructions +0.00% from the good end (+83.37% at the bad end) |
| 5 | `d60b4c68403e` fix(runtime): a device lane that misses the heap stops at its next ste | 53,621,235,456 | 379,029,266 | bad | instructions +83.37% from the good end (+83.37% at the bad end) |
| 6 | `737cd8e89530` test(io): every test file gets a fresh /tmp name, and a gate's shard i | 29,241,369,011 | 379,029,258 | good | instructions +0.00% from the good end (+83.37% at the bad end) |

## Per function, parent to first bad commit (Cachegrind, instructions)

The functions that changed, largest first; together +24,379,866,445. A function carrying at least 5% of that is marked.

| function | parent | commit | change | share | |
|---|---:|---:|---:|---:|---|
| `WL_FID_0x5734508f2a6198d9a87a28d4c58bfbae_main_cpar` | 18,927,533,884 | 43,304,059,674 | +24,376,525,790 | 100.0% | moved |
| `WL_FID_0x5734508f2a6198d9a87a28d4c58bfbae_main_mp_step` | 57,670,824 | 59,440,312 | +1,769,488 | 0.0% |  |
| `WL_FID_0x5734508f2a6198d9a87a28d4c58bfbae_main_blocks2_4` | 48,778,486 | 50,351,350 | +1,572,864 | 0.0% |  |
| `WL_FID_0x5734508f2a6198d9a87a28d4c58bfbae_main_blocks2_3` | 43,423,450 | 43,422,554 | -896 | -0.0% |  |
| `WL_FID_0x5734508f2a6198d9a87a28d4c58bfbae_main_blocks2_5` | 49,606,626 | 49,605,858 | -768 | -0.0% |  |
| `WL_FID_0x7185f5844710249c5ac77956f6514eb7_main_RMSNorm_c19` | 28,164 | 28,140 | -24 | -0.0% |  |
| `WL_FID_0x7185f5844710249c5ac77956f6514eb7_main_LinearNBF_c27` | 84,936,672 | 84,936,651 | -21 | -0.0% |  |
| `WL_FID_0xe1214263ebd97956a02f4f3ea7544c84_main_bpar` | 5,716 | 5,722 | +6 | 0.0% |  |
| `WL_FID_0xe1214263ebd97956a02f4f3ea7544c84_main_fpar` | 5,716 | 5,722 | +6 | 0.0% |  |

All of them: `functions.tsv`.

## The emitted C, parent to first bad commit

Definitions whose text differs (lines added, removed): `(top-level)` (+12 -9), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list2` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_blk_len` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_pick` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_step` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_row` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_rows` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_write` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cwr` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cwr_add` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_dotg` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_dotr` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_fst_nat` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_gcols` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_gemm_ac` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_grows` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_half` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_half_go` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_leb` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_mmul_fin` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_mmul_nt_fin` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_mmul_tn_fin` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_mp_s4` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pick0` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g0` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g1` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g2` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g3` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g4` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g5` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g6` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_g7` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_line` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pk_lines` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_pkt_leaf` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_read_l` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_sl_row` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_sl_rows` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_split_depth` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_split_pick` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_cell` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_cols` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_comb` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_dot` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_fin` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_g` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_lcols` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_lfin` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_lrows` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_out_seq` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_pk2` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_rows` (+0 -1), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_t8_set` (+1 -2), `spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_write_la` (+0 -1), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_cbrows` (+0 -1), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_depth` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_depth_go` (+0 -1), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_join2` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_join3` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_join4` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_pk_b2` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_pk_d` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_pk_leaf` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_pk_of` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_rblock` (+1 -2), `spin_0x5734508f2a6198d9a87a28d4c58bfbae_main_tg_c` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_MSE` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_RoPE` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_a2_b2` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_copy_leaf` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_dup_fin` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew1_leaf_0` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew2_leaf_0` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew2_leaf_1` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew2_leaf_2` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew_d2` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_ew_depth` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_mom_b` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_mom_fin` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_mom_leaf` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_mpair_a` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_opt_fin` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_opt_leaf` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_p2_b2` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_q4_b` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_sgd_fin` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_sgd_leaf` (+1 -2), `spin_0x7185f5844710249c5ac77956f6514eb7_main_zip_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Ew_zip_0` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Id_0` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Id_1` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_MSE` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Mat_add` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Mat_dump` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Mat_restore` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Mat_store` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Mat_sum2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_OptCfg_c1` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_OptCfg_c2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_OptCfg_ok` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_OptState_join` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_OptState_split` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Opt_at` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Opt_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Opt_mat` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Opt_mom_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_Opt_sgd_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_RoPE` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_a2_b` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ab3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_acc_set` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_act_b2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_decay` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_grad` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_m` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_v` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adam_w` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adamh_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adamh_leaf` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adamh_mat` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_adamhv_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_attn_tree` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_beta_ok` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bg_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bgroup` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bgroups` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bgroups_u` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bheads` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bits` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bleaf` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_block_in` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_block_out` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_blocks_in` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_both_b3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bslices` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bu1` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bu2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bu3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bu4` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_bunit` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_cfg_stop` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_cols_in` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_copy_n` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_cut` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_db_of` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_dblocks_in` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_depth` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_depth_go` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_dg_add` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_dm_of` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_dot0` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_drow` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ew1_l_3` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ew2_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ew2_l_0` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ew2_l_4` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ew2_l_7` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_f32_add` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_f32_mul` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fgroups` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fheads` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fleaf` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fs_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fs_o` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fslices` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fu1` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fu2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_fu3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_funit` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_g_add_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_g_set2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_gain_bwd_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_gfix` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_gr2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_gr3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_grow` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_grows` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_gw` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_hb1` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_hb2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_hb3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_hb4` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_hb5` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_head_bwd` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_head_cols` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_head_f2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_head_fwd` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_kv_of` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_lnb_b3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_lnb_f2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_load_cells` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mat_dump_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mat_restore_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mat_step` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mat_step_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mat_store_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mom_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mse_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mse_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_mul2_f3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_no_step` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pa_second` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pacc` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pair_f4` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pair_s3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pdiv` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pexp` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_f2u` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_half` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_new` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_of` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_of_bits` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_pick` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_put` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_to` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_u2f` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ph_words` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_phv_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pick_copy` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pmax` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pmax0` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pmul` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pmul_copy` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pr_of` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_probs` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_prow` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_prow2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_prow3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_prows` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_psm2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_psm3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_psmc` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_pw` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_q_start` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_qrow` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rcat` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_b2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_bwd` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_f2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_fwd` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_inv` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rms_w` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_dot` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_row` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_row2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_row3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_rows` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsb_w` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsf_row` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsf_row2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rmsf_rows` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_ang` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_e` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_fin` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_go` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_go2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_one` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_p2` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_p3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_rope_tab` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_sdot` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_seq_b3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_seq_f3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_seq_s3` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_sgd_l` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_sigmoid_v` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_silu_d` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_silu_v` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ssq` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_store_cells` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_tree_sum` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts5` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_add` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_carry` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_first` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_go` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_pair` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_pairs` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_pass` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ts_put` (+1 -2), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ub_row` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_ud_row` (+0 -1), `spin_0xe1214263ebd97956a02f4f3ea7544c84_main_zeros_a` (+1 -2), `spin_Array_fork` (+1 -2), `spin_Array_join` (+1 -2), `spin_Bool_and` (+1 -2), `spin_Bool_pick` (+1 -2), `spin_Cmp_is_le` (+1 -2), `spin_F32_max` (+1 -2), `spin_IO_die` (+1 -2), `spin_List_reverse` (+1 -2), `spin_List_reverse_go` (+0 -1), `spin_Nat_div` (+1 -2), `spin_Nat_is_le` (+1 -2), `spin_Nat_mod` (+1 -2), `spin_Pair_fst` (+1 -2), `spin_Pair_snd` (+1 -2), `spin_______lib_mb_f2u` (+1 -2), `spin_______lib_mb_hash` (+1 -2), `spin_______lib_mb_hash_go` (+0 -1), `spin_flat_v` (+1 -2), `spin_gen` (+1 -2), `spin_gen_l` (+0 -1), `spin_hsh` (+1 -2), `spin_input` (+1 -2), `spin_mse` (+1 -2), `spin_ones` (+1 -2), `spin_target` (+1 -2), `spin_val` (+1 -2), `spin_w` (+1 -2), `term_drop` (+1 -1), `work_loop` (+0 -1).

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
@@ -1940,4 +1943,6 @@
 
 
+#define err_spun(e, n) (*e.stop || (++*n & 4095) == 0 && err_seen(e.mem))
+
 #else
 
@@ -1958,4 +1963,6 @@
 
 
+#define err_spun(e, n) 0
+
 // Flush if free, report the fault, then re-raise its signal.
 
@@ -1963,5 +1970,4 @@
 
 #define err_seen(H)    (DEVICE && a32_load(a32_at(H, H_ERROR_CODE)) != 0)
-#define err_spun(H, n) ((++*(n) & 4095) == 0 && err_seen(H))
 
 #if __METAL_VERSION__ >= 320
@@ -6999,8 +7005,7 @@
   }
   a32_store(get, *get + 1);
-  u32 spin = 0;
   for (;;) {
     Term r = work_loop(e, stk, t, seq);
-    if (r == 0) {
+    if (r == 0 || err_seen(H)) {
       return 2;
     }
@@ -7008,7 +7013,4 @@
       bool nofk = fid_nofk(term_aux(r));
       Term k    = H[task_tail(r)];
-      if (err_spun(H, &spin)) {
-        return 2;
-      }
       if (stride != 0 && nofk && (DEVICE || k == TERM_HOLE
         || !fid_resw(term_aux(k)) || fid_nofk(term_aux(k)))) {
@@ -7066,5 +7068,6 @@
   u32 me     = row * CUBE_T + stride * lane;
   u32 rg     = pass == 1 ? ring_flip(me) : me;
-  Env e      = { H, H + ALC_OFF + me };
+  u32 stop   = 0;
+  Env e      = { H, H + ALC_OFF + me, &stop };
   DEV Term* stk = (DEV Term*)(H + STAK_OFF + me);
   if (lane == 0) {
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list
@@ -1,9 +1,8 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list(Env e, THR Term* o, Term r0, Term r1, Term r2, u64 q2) {
-  u32 wpoll = 0;
   Term h2 = r2;
   Term _r_0 = r0;
   Term _c_0 = r1;
   Term _m_0 = r2;
-  WL_SPIN
+  for (;;) {
     Term _a_0 = nat_mul(e, _r_0, _c_0);
     Term _at_0 = _m_0 == h2 ? q2 : blk_loc(e.mem, _m_0);
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list2
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list2
@@ -1,9 +1,8 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_Mat_to_list2(Env e, THR Term* o, Term r0, u64 q0, Term r1, u64 q1) {
-  u32 wpoll = 0;
   Term h0 = r0;
   Term h1 = r1;
   Term _al_0 = r0;
   Term _al_1 = r1;
-  WL_SPIN
+  for (;;) {
     o[0] = _al_0;
     o[1] = _al_1;
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_blk_len
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_blk_len
@@ -1,7 +1,6 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_blk_len(Env e, THR Term* o, u32 r0, u32 r1) {
-  u32 wpoll = 0;
   u32 _bi_0 = r0;
   u32 _k_0 = r1;
-  WL_SPIN
+  for (;;) {
     Term _a_0 = U32_BIN(_bi_0, *, 1024ull);
     Term _a_1 = U32_BIN(_k_0, -, _a_0);
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_pick
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_pick
@@ -1,8 +1,7 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_pick(Env e, THR Term* o, u32 r0, Term r1, Term r2) {
-  u32 wpoll = 0;
   u32 _ok_0 = r0;
   Term _d_0 = r1;
   Term _p_0 = r2;
-  WL_SPIN
+  for (;;) {
     if (_ok_0 == 1) {
       o[0] = _d_0;
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_step
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_step
@@ -1,8 +1,7 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cap_step(Env e, THR Term* o, Term r0, Term r1, Term r2) {
-  u32 wpoll = 0;
   Term _r_0 = r0;
   Term _r_1 = r1;
   Term _n_0 = r2;
-  WL_SPIN
+  for (;;) {
     Term _o_0[1];
     if (spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_leb(e, _o_0, _n_0, _r_1) == 0) {
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_row
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_row
@@ -1,4 +1,3 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_row(Env e, THR Term* o, u32 r0, Term r1, u32 r2, Term r3, u64 q3, Term r4, u64 q4) {
-  u32 wpoll = 0;
   Term h3 = r3;
   Term h4 = r4;
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_rows
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_rows
@@ -1,4 +1,3 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_rows(Env e, THR Term* o, u32 r0, Term r1, u32 r2, u32 r3, Term r4, u32 r5, Term r6, u64 q6, Term r7, u64 q7) {
-  u32 wpoll = 0;
   Term h6 = r6;
   Term h7 = r7;
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_write
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_write
@@ -1,4 +1,3 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cb_write(Env e, THR Term* o, u32 r0, Term r1, u64 q1, Term r2, u32 r3, Term r4, u64 q4) {
-  u32 wpoll = 0;
   Term h1 = r1;
   Term h4 = r4;
--- parent/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cwr
+++ commit/spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cwr
@@ -1,4 +1,3 @@
 INLINE Term spin_0x0f6479f09ada7ae614e64e31e8f5a730_main_cwr(Env e, THR Term* o, u32 r0, u32 r1, u32 r2, Term r3, u64 q3) {
-  u32 wpoll = 0;
   Term h3 = r3;
   u32 _ac_0 = r0;
@@ -6,5 +5,5 @@
```
3540 more lines in `c.diff`, the whole file's diff.

## Again

From a clone of this repository (bun, clang and valgrind on PATH):

```sh
make data
scripts/count.sh 737cd8e89530 block-step
scripts/count.sh d60b4c68403e block-step
scripts/bisect.sh block-step v2.0.40 v2.0.41 ir
```

The run: https://github.com/nuxyel/metalbend/actions/runs/48680766357.
